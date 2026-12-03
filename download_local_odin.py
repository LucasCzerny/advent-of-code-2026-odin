from __future__ import annotations

import hashlib
import json
import os
import platform
import shutil
import stat
import sys
import tarfile
import tempfile
import urllib.error
import urllib.request
import zipfile
from pathlib import Path

RELEASE_API = "https://api.github.com/repos/odin-lang/Odin/releases/latest"
USER_AGENT = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0"


def detect_target() -> tuple[str, str]:
    if sys.platform.startswith("linux"):
        os_name = "linux"
    elif sys.platform == "darwin":
        os_name = "macos"
    elif sys.platform in {"win32", "cygwin"}:
        os_name = "windows"

    machine = platform.machine().lower()
    if machine in {"x86_64", "amd64", "x64"}:
        arch = "amd64"
    elif machine in {"aarch64", "arm64"}:
        arch = "arm64"
    else:
        arch = machine

    return os_name, arch


def fetch_release() -> dict:
    headers = {"Accept": "application/vnd.github+json", "User-Agent": USER_AGENT}
    token = os.environ.get("GITHUB_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"

    request = urllib.request.Request(RELEASE_API, headers=headers)
    try:
        with urllib.request.urlopen(request) as response:
            return json.load(response)
    except urllib.error.HTTPError as error:
        try:
            message = json.load(error).get("message", str(error))
        except (json.JSONDecodeError, AttributeError):
            message = str(error)
        raise RuntimeError(f"GitHub API request failed: {message}") from error


def select_asset(release: dict, os_name: str, arch: str) -> dict:
    prefix = f"odin-{os_name}-{arch}-"
    assets = release.get("assets") or []
    for asset in assets:
        if str(asset.get("name", "")).startswith(prefix):
            return asset
    names = ", ".join(str(asset.get("name", "")) for asset in assets) or "none"
    raise RuntimeError(f"no Odin build for {os_name}-{arch} (available: {names})")


def download(asset: dict, destination: Path) -> None:
    name = asset["name"]
    print(f"Downloading {name}...", file=sys.stderr)
    request = urllib.request.Request(
        asset["browser_download_url"], headers={"User-Agent": USER_AGENT}
    )
    try:
        with urllib.request.urlopen(request) as response, destination.open("wb") as file:
            total = int(response.headers.get("Content-Length") or 0)
            downloaded = 0
            for chunk in iter(lambda: response.read(1 << 20), b""):
                file.write(chunk)
                downloaded += len(chunk)
                if sys.stderr.isatty():
                    percent = downloaded * 100 / total if total else 0.0
                    sys.stderr.write(f"\r{percent:5.1f}% ({downloaded / 1_000_000:.1f} MB)")
                    sys.stderr.flush()
    except urllib.error.URLError as error:
        if sys.stderr.isatty():
            sys.stderr.write("\n")
        raise RuntimeError(f"failed to download {name}: {error}") from error

    if sys.stderr.isatty():
        sys.stderr.write("\n")


def verify_checksum(path: Path, digest: str | None) -> None:
    if not digest:
        return

    algorithm, _, expected = digest.partition(":")
    if algorithm != "sha256" or not expected:
        raise RuntimeError(f"unsupported checksum format: {digest}")

    hasher = hashlib.sha256()
    with path.open("rb") as file:
        for chunk in iter(lambda: file.read(1 << 20), b""):
            hasher.update(chunk)

    actual = hasher.hexdigest()
    if actual != expected:
        raise RuntimeError(f"checksum mismatch for {path.name}: expected {expected}, got {actual}")


def extract(archive: Path, destination: Path, name: str) -> None:
    if name.endswith(".zip"):
        with zipfile.ZipFile(archive) as zip_file:
            base = destination.resolve()
            for member in zip_file.infolist():
                if not (destination / member.filename).resolve().is_relative_to(base):
                    raise RuntimeError(f"unsafe path in archive: {member.filename}")
            zip_file.extractall(destination)
    elif name.endswith((".tar.gz", ".tgz")):
        with tarfile.open(archive) as tar_file:
            base = destination.resolve()
            for member in tar_file.getmembers():
                if not (destination / member.name).resolve().is_relative_to(base):
                    raise RuntimeError(f"unsafe path in archive: {member.name}")
            try:
                tar_file.extractall(destination, filter="tar")
            except TypeError:
                tar_file.extractall(destination)
    else:
        raise RuntimeError(f"unsupported archive format: {name}")


def locate_distribution(extracted: Path) -> tuple[Path, Path]:
    binaries = [
        path
        for candidate in ("odin", "odin.exe")
        for path in extracted.rglob(candidate)
        if path.is_file()
    ]
    if not binaries:
        raise RuntimeError("could not find the Odin compiler in the downloaded archive")

    binary = min(binaries, key=lambda path: len(path.relative_to(extracted).parts))
    return binary.parent, binary


def install(source: Path, destination: Path) -> None:
    try:
        if destination.is_symlink() or destination.is_file():
            destination.unlink()
        elif destination.is_dir():
            shutil.rmtree(destination)

        destination.mkdir(parents=True)
        for entry in list(source.iterdir()):
            shutil.move(str(entry), str(destination / entry.name))
    except OSError as error:
        raise RuntimeError(f"could not install into {destination}: {error}") from error


def main() -> int:
    project_root = Path(__file__).resolve().parent
    destination = project_root / ".odin"

    try:
        os_name, arch = detect_target()
        release = fetch_release()
        asset = select_asset(release, os_name, arch)

        with tempfile.TemporaryDirectory(prefix=".odin-download-", dir=project_root) as temporary:
            temporary_path = Path(temporary)
            archive = temporary_path / asset["name"]
            download(asset, archive)
            verify_checksum(archive, asset.get("digest"))

            extracted = temporary_path / "extracted"
            extracted.mkdir()
            extract(archive, extracted, asset["name"])

            distribution, binary = locate_distribution(extracted)
            install(distribution, destination)

        target = destination / binary.name
        if os.name != "nt":
            target.chmod(target.stat().st_mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)

        print(f"Odin installed at {target}")
        return 0
    except (
        RuntimeError,
        OSError,
        json.JSONDecodeError,
        zipfile.BadZipFile,
        tarfile.TarError,
    ) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
