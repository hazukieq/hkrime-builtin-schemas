# hkrime-builtin-schemas

Official audited built-in schemas, lexicons, conversion tables, and association tables shared by **hkrime (Android)**, **hkrime-ibus (Linux)**, and **hkrime-win (Windows)**.

All files in this repository are strictly audited to exclude personal user dictionaries, private corpora, and personal model weights.

## Included Schemas

| Schema ID | Name | Shared Dict (`.hkdict`) | Shared UserDB (`.hkudb`) |
|---|---|---|---|
| `hakka` | 高峰客语 | `hakka` | `hakka` |
| `hakka_general` | 高峰客语·通用 | `hakka` (shared) | `hakka` (shared) |
| `rime_ice` | 雾凇拼音 | `rime_ice` | `rime_ice` |
| `double_pinyin_flypy` | 小鹤双拼 | `rime_ice` (shared) | `rime_ice` (shared) |

## Audit & Package

```bash
./script/audit-and-pack.sh /tmp/hkrime-builtin-schemas.tar.xz
```
