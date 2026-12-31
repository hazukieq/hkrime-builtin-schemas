# hkrime-builtin-schemas

Official audited built-in schemas, lexicons, conversion tables, and association tables shared by **hkrime (Android)**, **hkrime-ibus (Linux)**, and **hkrime-win (Windows)**.

All files in this repository are strictly audited to exclude personal user dictionaries, private corpora, and personal model weights.

## Included Schemas (Built-in Core)

| Schema ID | Name | Paradigm | Shared Dict (`.hkdict`) | Shared UserDB (`.hkudb`) |
|---|---|---|---|---|
| `hakka` | 高峰客语 | phonology | `hakka` | `hakka` |
| `hakka_tone` | 高峰客语·带调 | phonology | `hakka_tone` | `hakka` (shared) |
| `rime_ice` | 雾凇拼音 | phonology | `rime_ice` | `rime_ice` |
| `double_pinyin_flypy` | 小鹤双拼 | double_pinyin | `rime_ice` (shared) | `rime_ice` (shared) |
| `english_us` | English (US) | table | `english_us` | `english_us` |
| `wubi86` | 五笔86 | table | `wubi86` | `wubi86` |
| `stroke` | 五笔画 | table | `stroke` | `stroke` |
| `radical_pinyin` | 部件拆字 | table | `radical_pinyin` | — |
| `ipa_yunlong` | 雲龍國際音標 | table | `ipa_yunlong` | — |

## Extra Schemas (`extra/`)

Optional language packs not bundled into the default core tarball:

| Directory | Schema ID | Name | Notes |
|---|---|---|---|
| `extra/jp` | `japanese` | 日本語 | Schema & Romaji/Kana tables; full Mozc dict + POS matrix via `hkrime-model` (`ja-schema-pack.zip`) |
| `extra/kor` | `korean` | 한국어 (두벌식) | 2-beolsik Hangul composer (`composer = "hangul"`) + starter Hangul/Hanja lexicon |
| `extra/viet` | `vietnamese` | Tiếng Việt (Telex) | Vietnamese Telex composer (`composer = "telex"`) + starter Hán-Việt lexicon |

## Audit & Package

```bash
./script/audit-and-pack.sh /tmp/hkrime-builtin-schemas.tar.xz
./script/sync-to-android.sh
```
