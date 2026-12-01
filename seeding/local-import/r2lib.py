"""Minimal SigV4 client for R2 (HEAD, PUT file, server-side copy). Credentials from the environment (r2-prod.env)."""
import datetime, hashlib, hmac, os, urllib.request, urllib.error

acct, k, s = os.environ["R2_ACCOUNT_ID"], os.environ["R2_ACCESS_KEY_ID"], os.environ["R2_SECRET_ACCESS_KEY"]
host = f"{acct}.r2.cloudflarestorage.com"
hm = lambda key, msg: hmac.new(key, msg.encode(), hashlib.sha256).digest()


def sign(method, path, extra, payload_hash):
    t = datetime.datetime.now(datetime.timezone.utc); amz = t.strftime("%Y%m%dT%H%M%SZ"); day = t.strftime("%Y%m%d")
    h = {"host": host, "x-amz-content-sha256": payload_hash, "x-amz-date": amz, **extra}
    names = sorted(h)
    canon = "\n".join([method, path, "", "".join(f"{x}:{h[x]}\n" for x in names), ";".join(names), payload_hash])
    scope = f"{day}/auto/s3/aws4_request"
    sts = "\n".join(["AWS4-HMAC-SHA256", amz, scope, hashlib.sha256(canon.encode()).hexdigest()])
    key = hm(hm(hm(hm(("AWS4" + s).encode(), day), "auto"), "s3"), "aws4_request")
    sig = hmac.new(key, sts.encode(), hashlib.sha256).hexdigest()
    h["authorization"] = f"AWS4-HMAC-SHA256 Credential={k}/{scope}, SignedHeaders={';'.join(names)}, Signature={sig}"
    return h


EMPTY = hashlib.sha256(b"").hexdigest()


def head(bucket, key):
    """Size in bytes, or None when the object is not there."""
    path = f"/{bucket}/{key}"
    req = urllib.request.Request(f"https://{host}{path}", headers=sign("HEAD", path, {}, EMPTY), method="HEAD")
    try:
        return int(urllib.request.urlopen(req, timeout=60).headers["content-length"])
    except urllib.error.HTTPError as e:
        if e.code == 404:
            return None
        raise


def copy(src_bucket, dst_bucket, key):
    path = f"/{dst_bucket}/{key}"
    h = sign("PUT", path, {"x-amz-copy-source": f"/{src_bucket}/{key}"}, EMPTY)
    urllib.request.urlopen(urllib.request.Request(f"https://{host}{path}", headers=h, method="PUT"), timeout=600)


def put_file(bucket, key, file, sha256):
    """PUT a file whose sha256 is known (signed payload hash: R2 rejects the upload when the bytes differ)."""
    path = f"/{bucket}/{key}"
    size = os.path.getsize(file)
    h = sign("PUT", path, {}, sha256)
    h["content-length"] = str(size)
    with open(file, "rb") as f:
        urllib.request.urlopen(urllib.request.Request(f"https://{host}{path}", data=f, headers=h, method="PUT"), timeout=1800)
