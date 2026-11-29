"""A small, read-only client for the Prove2Me API (https://prove2.me/api/v1), used by import_prove2me.py.

The API key (`p2m_…`, 30 days) is read from ~/.config/proofexchange/prove2me/token or $PROVE2ME_TOKEN_FILE and
exchanged for 1-hour access tokens. It is never printed and only ever sent to prove2.me.
"""
import json
import os
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

BASE = "https://prove2.me/api/v1"


class Client:
    def __init__(self):
        path = Path(os.environ.get("PROVE2ME_TOKEN_FILE", "~/.config/proofexchange/prove2me/token")).expanduser()
        self._key = path.read_text().strip()
        self._token, self._expires = None, 0.0

    def _raw(self, method, path, body=None, auth=True):
        headers = {"Content-Type": "application/json", "Accept": "application/json",
                   "User-Agent": "open-problems-importer"}
        if auth:
            headers["Authorization"] = f"Bearer {self._access()}"
        req = urllib.request.Request(BASE + path, method=method, headers=headers,
                                     data=None if body is None else json.dumps(body).encode())
        with urllib.request.urlopen(req, timeout=300) as res:
            return json.loads(res.read())

    def _access(self):
        if not self._token or time.time() > self._expires - 300:
            res = self._raw("POST", "/agent/refresh", {"api_key": self._key}, auth=False)
            self._token, self._expires = res["access_token"], time.time() + 3000
        return self._token

    def get(self, path, **params):
        query = urllib.parse.urlencode({k: v for k, v in params.items() if v is not None}, doseq=True)
        for attempt in range(6):
            try:
                return self._raw("GET", path + ("?" + query if query else ""))
            except urllib.error.HTTPError as e:
                if e.code == 401:
                    self._token = None
                elif e.code not in (429, 500, 502, 503, 504):
                    raise
            except (TimeoutError, urllib.error.URLError, ConnectionError):
                pass
            time.sleep(min(60, 5 * 2 ** attempt))
        raise RuntimeError(f"giving up on GET {path}")

    def pages(self, path, key, cache, limit=200, **params):
        """Every row of a paged listing, each page kept in `cache` so an interrupted run resumes."""
        cache.mkdir(parents=True, exist_ok=True)
        rows, offset = [], 0
        while True:
            page = cache / f"{offset:07d}.json"
            if page.exists():
                data = json.loads(page.read_text())
            else:
                data = self.get(path, limit=limit, offset=offset, **params)
                page.write_text(json.dumps(data))
                time.sleep(0.5)
            rows += data[key]
            offset += limit
            if offset >= data["total"] or not data[key]:
                return rows
