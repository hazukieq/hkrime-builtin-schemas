#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_FILE="${1:-${ROOT_DIR}/hkrime-builtin-schemas.tar.xz}"

python3 - "${ROOT_DIR}" << 'PY'
import glob, os, re, sys, tomllib

root = sys.argv[1]
forbidden_name = re.compile(r"(personal|private|userdb|\.hkudb|hakka_nlm|bilingual_lm|neural_cache|\.klm$|\.bin$)", re.I)
secret_rx = [
    ("phone_cn", re.compile(r"(?<!\d)1[3-9]\d{9}(?!\d)")),
    ("email", re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")),
    ("id_card", re.compile(r"(?<!\d)\d{17}[\dXx](?!\d)")),
    ("url", re.compile(r"https?://|www\.")),
    ("token", re.compile(r"ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY")),
]

errors = []
for sub in ("schemas", "dicts", "conv", "assoc"):
    for p in sorted(glob.glob(os.path.join(root, sub, "**/*"), recursive=True)):
        if not os.path.isfile(p):
            continue
        rel = os.path.relpath(p, root)
        if forbidden_name.search(rel):
            errors.append(f"Forbidden file name: {rel}")
            continue
        seen = set()
        with open(p, encoding="utf-8") as f:
            for lineno, ln in enumerate(f, 1):
                s = ln.rstrip("\r\n")
                if not s or s.startswith("#"):
                    continue
                for name, rx in secret_rx:
                    if rx.search(s):
                        errors.append(f"Sensitive pattern ({name}) in {rel}:{lineno}")
                if sub == "dicts":
                    parts = s.split("\t")
                    if rel.endswith("_gloss.tsv"):
                        if len(parts) < 2 or not parts[0] or (not parts[1] and (len(parts) < 3 or not parts[2])):
                            errors.append(f"Malformed gloss TSV entry in {rel}:{lineno}")
                            continue
                        continue
                    if len(parts) < 2 or not parts[0] or not parts[1]:
                        errors.append(f"Malformed TSV entry in {rel}:{lineno}")
                        continue
                    k = (parts[0], parts[1], parts[3], parts[4]) if len(parts) >= 5 else (parts[0], parts[1])
                    if k in seen:
                        errors.append(f"Duplicate entry in {rel}:{lineno}: {k}")
                    seen.add(k)

# Verify every schema's declared lexicon source exists
for sp in sorted(glob.glob(os.path.join(root, "schemas", "*.toml"))):
    with open(sp, "rb") as f:
        cfg = tomllib.load(f)
    for src in cfg.get("lexicon", {}).get("sources", []):
        fn = src["file"] if isinstance(src, dict) else src
        fp = os.path.join(root, "dicts", fn)
        if not os.path.isfile(fp):
            errors.append(f"Missing lexicon source '{fn}' referenced by {os.path.basename(sp)}")

if errors:
    for e in errors[:20]:
        print("AUDIT FAIL:", e, file=sys.stderr)
    sys.exit(1)
print("AUDIT PASSED: 0 privacy/format/duplicate/missing-source issues")
PY

tar -cJf "${OUT_FILE}" -C "${ROOT_DIR}" schemas dicts assoc conv scoring_profile.toml
sha256sum "${OUT_FILE}" > "${OUT_FILE}.sha256"
ls -lh "${OUT_FILE}"
cat "${OUT_FILE}.sha256"
