"""Saytni shu kompyuterda sinab ko'rish: python local.py"""
import os
import secrets
import subprocess
import sys
import threading
import venv
import webbrowser
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DIR = ROOT / "local-data"
PY = DIR / "venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
PORT = os.environ.get("PORT", "8000")

if sys.version_info < (3, 10):
    sys.exit("Python 3.10 yoki yangirog'i kerak: https://www.python.org/downloads/")
if __name__ == "__main__":
    DIR.mkdir(exist_ok=True)
    done = DIR / "ready"
    if not done.exists():
        print("Birinchi marta tayyorlanmoqda, internet kerak. 1-3 daqiqa kuting...", flush=True)
        venv.create(DIR / "venv", with_pip=True)
        subprocess.run([str(PY), "-m", "pip", "install", "-q", "--disable-pip-version-check", "-r", str(ROOT / "server" / "requirements-local.txt")], check=True)
        done.touch()
    keys = DIR / "keys.txt"
    if not keys.exists():
        keys.write_text(secrets.token_hex(32) + "\n" + secrets.token_urlsafe(9), encoding="utf-8")
    secret, password = keys.read_text(encoding="utf-8").split()
    url = f"http://localhost:{PORT}"
    env = {**os.environ, "DATABASE_URL": "sqlite:///" + (DIR / "sayt.db").as_posix(), "SECRET_KEY": secret, "SITE_URL": url, "ADMIN_EMAIL": "admin@example.com", "ADMIN_PASSWORD": password}
    print(f"\nSayt: {url}\nAdministrator: admin@example.com\nParol: {password}\n\nTo'xtatish uchun shu oynani yoping.\n", flush=True)
    if not os.environ.get("NO_BROWSER"):
        threading.Timer(4, webbrowser.open, [url]).start()
    try:
        sys.exit(subprocess.run([str(PY), "-m", "uvicorn", "server.main:app", "--host", "127.0.0.1", "--port", PORT, "--log-level", "warning"], cwd=ROOT, env=env).returncode)
    except KeyboardInterrupt:
        pass
