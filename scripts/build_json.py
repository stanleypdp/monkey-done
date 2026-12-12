#!/usr/bin/env python3
"""Rebuild assets/monkey.json from assets/monkey.txt (run after editing the art)."""
import json, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
art = (root / "assets" / "monkey.txt").read_text(encoding="utf-8").rstrip("\n")
(root / "assets" / "monkey.json").write_text(
    json.dumps({"systemMessage": "\n" + art + "\n"}), encoding="utf-8")
print("assets/monkey.json updated")
