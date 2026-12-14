# FMP_AcademicPaper — 論文管理 (Academic Paper Management), ported to 4D

A 4D (21 R5) project port of the Claris FileMaker sample app
「論文管理」 (Academic Paper Management) distributed at
<https://content.claris.com/jpapps/0093>.

The original sample application is © 株式会社スプラッシュ (<https://splash.jp>),
distributed as a free FileMaker sample (2021/11/01, revised 2024/08/30).
This repository contains only a 4D port of its behavior; it is not endorsed
by or affiliated with 株式会社スプラッシュ, and no FileMaker file, icon, or
other original binary asset is included.

## What was ported

| FileMaker | 4D |
|---|---|
| Tables `article` (16 used fields) / `auther` (著者) / `systemDefault` | DataClasses `Articles` / `Authors` / `SystemDefaults` (Project/Sources/catalog.4DCatalog) |
| Stored calculation `c書誌事項` | `Article_BiblioText` (recomputed live; formula reverse-engineered from the 8 shipped values) |
| Stored calculations `c著者名`, `c書出用著者名` | `Article_AuthorsLine` (display: max 3 names; export: all) |
| `c所属付著者`, `c論文タイプ`, `c言語タイプ`, `c参考文献書出用`, `c書出用キーワード` | `Author_DisplayName`, `Article_TypeText`, `Article_LanguageText`, `Article_ReferenceText`, `Article_KeywordsExport` |
| Layouts (list, detail, find, author, settings, about) | Project forms in Project/Sources/Forms (ArticleList, ArticleDetail, FindDialog, AuthorDialog, SystemSettings, About) |
| Find mode (title / journal(誌名) / author / year / kind / language) | `Article_Find` + FindDialog |
| Sort by 誌名 / 発行年 | `Article_Select` sorts |
| Filters 雑誌和文 / 雑誌欧文 / 単行本和文 / 単行本欧文 / 全件 | sidebar buttons on ArticleList |
| xlsx export | `Export_ArticlesXlsx` (hand-built minimal OOXML package, zipped with `ZIP Create archive` — no plugin) |
| テキスト書出 (reference list) | `Export_CitationsText` |
| Sample data (8 papers, 23 author rows, system title 論文管理) | `SeedData` (runs once at startup when the data file is empty) |

Sample-data identifiers: FileMaker 主キー values are preserved in a `fmUUID`
column, and FileMaker record order in `seedSeq`, so tests can assert against
the original data.

## Running

Open `Project/FMP_AcademicPaper.4DProject` with 4D 21 R5. On first open the
data file is created and seeded automatically, then the ArticleList window
opens.

## Headless test suite

```bash
tool4d --project "$(pwd)/Project/FMP_AcademicPaper.4DProject" \
       --startup-method Test_All \
       --data "$(pwd)/Data/FMP_AcademicPaper.4DD" --create-data --skip-onstartup
```

43 assertions (counts, FK integrity, expected biblio/author lines for every
seed row, filters, sorts, finds, list rows, both exports including an OOXML
layout check via `ZIP Read archive`) write `test-report.json` at the project
root. `CompileTest` runs `Compile project` and writes `compile.json`
(currently: success, 0 errors, 0 warnings).

## Port decisions and limitations

- **Logo image not ported.** The FileMaker container field holding the app
  logo could not be extracted from the shipped source (fmp2json dumps field
  values, not container media). Forms are text-only.
- **Tables `blank` and `gSystem` not ported** (empty utility tables of the
  original).
- **Hand-built OOXML export.** The xlsx export writes the minimal
  SpreadsheetML package itself (one sheet, inline strings). Dates, formulas,
  and styles are out of scope for the sample.
- **`CONFIRM` without a result value.** In 4D 21 R5 `CONFIRM` has no function
  result (the [command reference](https://developer.4d.com/docs/commands/confirm)
  lists no `←` return and states *Modifies variables: OK*; confirmed by
  `Compile project`). Test the `OK` system variable instead of
  `If (CONFIRM(...))`.
- **`Select document` usage** (see the
  [command reference](https://developer.4d.com/docs/commands/select-document)).
  The classic `Replace` constant no longer resolves in 21 R5
  (`Compile project`: *The variable REPLACE has not been explicitly
  declared*); an invented constant name even *runs* in interpreted mode
  (undeclared variable → 0), so only the compiler reveals the mistake.
  The System Documents theme constant **`File name entry`** (value 32) is
  the option that lets the user type a new file name — without it only
  existing files can be picked. The command returns only the file
  **name**; the full path arrives in the `DOCUMENT` system variable
  (*Modifies variables: OK, Document, error*), which is a **system-style**
  path (`:` separators) — `File()`/`Folder()` default to POSIX, so convert
  it with `Convert path system to POSIX` (or pass `Path is system`) before
  use.
- **`Collection.orderBy()` does not sort in place** and rejects boolean
  criteria (`[45] Field or variable expected` for `"isFirst desc"`). Author
  ordering uses one precomputed numeric sort key
  (`isFirst, orderNo, seedSeq`) and captures the returned collection.
- **`ds.X.query("field :+ :1")` is not valid ORDA syntax** — `[1500] The
  ":1" attribute cannot be found`. Contains-matching uses the `@` wildcard:
  `query("name = :1"; "@"+value+"@")`.
- **Primary keys need explicit indexes.** A `<primary_key>` element alone is
  not enough when the data file's index metadata disagrees with the catalog:
  opens delete the indexes and saves fail with `dbmg [1500] Impossible to
  check non-indexed field … for uniqueness`. Declare
  `<index kind="regular" unique_keys="true" type="7">` on every PK (and on
  FK columns).
- **Method names are limited to 31 characters** (see
  [Identifiers](https://developer.4d.com/docs/Concepts/identifiers)). A
  32-character method name reported "Syntax error" at every call site, not
  at its own definition.
- **Modal dialog structure.** ArticleList runs non-blocking; detail, find,
  author, and settings dialogs are blocking `DIALOG`s whose own object
  methods call `ACCEPT`/`CANCEL` and close themselves first.
- FileMaker private-use-area characters found in the sample data were
  stripped during the port.

## Attribution

Original FileMaker sample: 株式会社スプラッシュ — <https://splash.jp>
(via Claris Japan sample apps, <https://content.claris.com/jpapps/0093>).
This port is an independent re-implementation for 4D.
