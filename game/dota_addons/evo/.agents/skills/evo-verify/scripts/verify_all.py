import argparse
import subprocess
import sys
from pathlib import Path

SCRIPTS_DIR = Path(__file__).resolve().parent
ADDON_ROOT = SCRIPTS_DIR.parents[3]
TOOLTIP_SCRIPT = ADDON_ROOT / ".agents" / "skills" / "valve-tooltip-format" / "scripts" / "format_tooltips.py"


def run_step(label: str, cmd: list[str]) -> bool:
    result = subprocess.run(cmd, cwd=str(ADDON_ROOT), capture_output=True, text=True)
    out = (result.stdout or "").strip()
    err = (result.stderr or "").strip()
    if result.returncode != 0:
        print(f"FAIL [{label}] (exit {result.returncode}):")
        if out:
            print(out)
        if err:
            print(err)
        return False
    if out:
        for line in out.splitlines():
            if line.strip():
                print(line)
    return True


def main() -> int:
    parser = argparse.ArgumentParser(description="Run all Evo static verifiers and clean logs.")
    parser.add_argument("--build", action="store_true", help="Run quiet npm build before checks.")
    parser.add_argument("--skip-tooltips", action="store_true", help="Skip Valve tooltip format check.")
    args = parser.parse_args()

    py = sys.executable
    steps: list[tuple[str, list[str]]] = []

    if args.build:
        steps.append(("build", [py, str(SCRIPTS_DIR / "clean_build_output.py"), "--build"]))

    steps.extend([
        ("zero-comments", [py, str(SCRIPTS_DIR / "verify_zero_comments.py")]),
        ("modifier-loc", [py, str(SCRIPTS_DIR / "verify_modifier_loc.py")]),
        ("file-size", [py, str(SCRIPTS_DIR / "verify_file_size.py")]),
    ])

    if not args.skip_tooltips and TOOLTIP_SCRIPT.exists():
        steps.append(("tooltips", [py, str(TOOLTIP_SCRIPT), "--check"]))

    if not args.build:
        steps.append(("clean-logs", [py, str(SCRIPTS_DIR / "clean_build_output.py"), "--clean-only"]))

    failed = False
    for label, cmd in steps:
        if not run_step(label, cmd):
            failed = True

    if failed:
        return 1
    print("OK: all evo-verify checks passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
