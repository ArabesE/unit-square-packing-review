"""Fetch Lake's public Git dependencies at the exact revisions in its manifest."""
import json
from pathlib import Path
import subprocess
import tempfile


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args], text=True).strip()


def fetch(package, destination):
    revision = package["rev"]
    if not destination.exists():
        with tempfile.TemporaryDirectory(dir=destination.parent) as scratch:
            checkout = Path(scratch) / "checkout"
            checkout.mkdir()
            git(checkout, "init", "--quiet")
            git(checkout, "remote", "add", "origin", package["url"])
            git(checkout, "fetch", "--quiet", "--depth=1", "--no-tags", "origin", revision)
            git(checkout, "checkout", "--quiet", "--detach", revision)
            # Lake resolves this package's widget bundle through its release tag.
            if package["name"] == "proofwidgets":
                git(checkout, "fetch", "--quiet", "--depth=1", "origin", "tag", package["inputRev"])
            checkout.rename(destination)
    if git(destination, "rev-parse", "HEAD") != revision:
        raise SystemExit(f"Existing checkout differs from the manifest: {package['name']}")
    if git(destination, "status", "--porcelain", "--untracked-files=no"):
        raise SystemExit(f"Tracked dependency files have local changes: {package['name']}")
    print(f"{package['name']} {revision}", flush=True)


project = Path(__file__).resolve().parents[1] / "formalization"
manifest = json.loads((project / "lake-manifest.json").read_text())
packages = project / manifest["packagesDir"]
packages.mkdir(parents=True, exist_ok=True)
for package in manifest["packages"]:
    fetch(package, packages / package["name"])
