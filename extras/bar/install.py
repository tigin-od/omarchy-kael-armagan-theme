#!/usr/bin/env python3
"""Install or remove the kael-armagan bar plugins.

    python3 install.py            # install and swap into your current bar layout
    python3 install.py --remove   # put the stock widgets back and delete the plugins

Your layout and per-widget settings are kept. Only the widget ids change.
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE / "plugins"
CONF = Path.home() / ".config/omarchy"
DEST = CONF / "plugins"
SHELL = CONF / "shell.json"
STOCK = Path(os.environ.get("OMARCHY_PATH", "/usr/share/omarchy")) / "config/omarchy/shell.json"

SWAP = {"omarchy.menu": "armagan.logo"}
for name in ("workspaces", "clock", "weather", "bluetooth", "monitor", "audio", "network", "power"):
    SWAP["omarchy." + name] = "armagan." + name
LABEL = {"id": "armagan.hud-label", "label": "@USER", "color": "#b026ff", "boxed": True}
LINE = "armagan.hud-line"
OURS = sorted(p.name for p in SRC.iterdir() if p.is_dir())


def write(conf):
    tmp = SHELL.with_name(".shell.json.kael-tmp")
    tmp.write_text(json.dumps(conf, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if SHELL.exists():
        shutil.copymode(SHELL, tmp)
    os.replace(tmp, SHELL)


def restart():
    if shutil.which("omarchy-restart-shell"):
        subprocess.run(["omarchy-restart-shell"], check=False)
    else:
        print("Restart the Omarchy shell to apply: omarchy restart shell")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--remove", action="store_true")
    args = ap.parse_args()

    source = SHELL if SHELL.exists() else STOCK
    if not source.exists():
        sys.exit(f"Cannot find {SHELL} or {STOCK}. Is this Omarchy 4?")
    conf = json.loads(source.read_text(encoding="utf-8"))
    layout = conf.setdefault("bar", {}).setdefault("layout", {})
    services = conf.setdefault("plugins", [])

    if args.remove:
        back = {v: k for k, v in SWAP.items()}
        for section, items in layout.items():
            kept = []
            for item in items:
                if item.get("id") == LABEL["id"]:
                    continue
                item["id"] = back.get(item.get("id"), item.get("id"))
                kept.append(item)
            layout[section] = kept
        conf["plugins"] = [s for s in services if s.get("id") != LINE]
        write(conf)
        for name in OURS:
            shutil.rmtree(DEST / name, ignore_errors=True)
        print("Removed the kael-armagan bar plugins.")
        restart()
        return

    existing = [n for n in OURS if (DEST / n).exists()]
    if existing:
        sys.exit("Already present in ~/.config/omarchy/plugins: " + ", ".join(existing)
                 + "\nNothing changed. Run with --remove first to reinstall.")

    DEST.mkdir(parents=True, exist_ok=True)
    for name in OURS:
        shutil.copytree(SRC / name, DEST / name)
    swapped = 0
    for items in layout.values():
        for i, item in enumerate(list(items)):
            if item.get("id") in SWAP:
                item["id"] = SWAP[item["id"]]
                swapped += 1
                if item["id"] == "armagan.logo":
                    items.insert(i + 1, dict(LABEL))
    services.append({"id": LINE})
    write(conf)
    print(f"Installed {len(OURS)} plugins and swapped {swapped} widgets in your bar.")
    restart()


if __name__ == "__main__":
    main()
