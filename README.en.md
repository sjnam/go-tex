# TeX: the Korean GWEB edition

[한국어](README.md)

This is a translation of `tex.web` (version 3.141592653), the literate program of TeX, Donald E. Knuth's
typesetting system, into Korean and Go. The original consists of English commentary and Pascal code; this
translation turns the commentary into Korean and the code into Go, and puts both into a single `.gw` file
(`tex.gw`) of GWEB, a WEB for Go.

The purpose of the translation is to understand TeX completely, and in particular to read the algorithms
in it closely. So it follows the original as faithfully as possible.

- It keeps the original's sections, section names, procedure and variable names, and program structure.
  It can be read side by side with Knuth's book *TeX: The Program* (Computers & Typesetting, Volume B).
- The document is written as if Knuth had used GWEB and Go from the start. Explanations that apply only
  to Pascal have been removed, and what changed in moving to Go is not set apart but worked into the
  commentary of the sections concerned. The history of TeX and Knuth's jokes are kept.
- The same `tex.gw` yields both a document for people to read (`tex.pdf`, about 860 pages) and a program
  that actually runs (`build/tex`). The program works like the real TeX and passes Knuth's TRIP test
  (see below).

The commentary is in Korean, but readers who do not read Korean can still follow a good deal. The Go
code keeps the original's structure and names (in camel case, see below), so it lines up with
*TeX: The Program* section by section, and `orig/names.tsv` pairs the English section names of the
original with their Korean names.

## Files

| File | Contents |
| --- | --- |
| `tex.gw` | The translation itself. Everything comes from here |
| `tex.pdf` | The typeset translation. Kept in the repository so it can be read without building |
| `tex-deco.pdf`, `tex-twill.pdf`, `tex-twill-deco.pdf` | Editions with a different look (see Building below) |
| `texlion.pdf` | The lion placed at the lower left of page 1 of `tex.pdf` |
| `tex-deco.ch` | Change file that puts a frame around every page (`make deco`, `make twill-deco`) |
| `decoframe.pdf` | The frame that `tex-deco.ch` lays under every page |
| `tex.bux` | Meanings, read by gtwill when making the mini-indexes, of names that appear only in prose and comments (`make twill`) |
| `Makefile` | Building, typesetting, testing (`make help` lists the rules) |
| `go.mod` | Go module definition |
| `tests/trip.sh` | The TRIP test |
| `tests/compare.sh` | Typesets a document with the real TeX as well and compares the DVI files |
| `tests/typeset-check.py` | Finds typesetting in `tex.pdf` that broke silently, without an error (quotes turned into accents, numbers broken in the wrong place, and so on) |
| `orig/tex.web` | The original that was translated (3.141592653 from CTAN) |
| `orig/names.tsv` | Table pairing the original's English section names with the Korean section names |

## Reading guide

### The shape of the document

Read `tex.pdf` in the repository; there is no need to build it. Like the original it is divided into 55
parts, and each part consists of numbered sections. Each section has commentary (the TeX part) and code
(the Go part) together. A `⟨…⟩` in the code means that a piece of code defined in another section is
inserted at that point, and the number of the section holding the definition is printed with it.

To make page breaks clean, this translation sometimes splits a long section into several, and it adds
sections to keep definitions and code apart. So the section numbers differ from the original's (1380
sections in the original, 1490 in the translation). To match it against the original or
*TeX: The Program*, use the section names (`orig/names.tsv`) and the index. The index, the last part,
lists every section where an identifier or an error message is used.

When the text refers to another section, it does not write the section number directly. Instead the
commentary of that section begins with `\seclabel{name}`, and the place that refers to it says
`\secref{name}`. Then references follow along automatically when sections are split or added and the
numbers change (typesetting must be run twice).

### Where to start

Knuth recommends reading from the beginning in order, since later parts use tools built in earlier ones.
On a first reading, the following order works well.

1. **Foundations (parts 1–8)**: the character set, input and output, the string pool, error handling,
   and `scaled` (units of 2^-16 pt) fixed-point arithmetic. The `badness` computation in part 7 underlies
   line breaking and page breaking.
2. **Data structures (parts 9–23)**: how nodes are allocated from the single huge array `mem` (part 9),
   the shapes of box, glue, and kern nodes (part 10), the semantic nest (part 16), the table of
   equivalents `eqtb` and saving and restoring by groups (parts 17–19), and the hash table (part 18).
3. **Input and macros (parts 24–29)**: tokens and token lists, the scanner `getNext` (part 24), macro
   expansion (part 25), reading numbers and dimensions (part 26), and conditionals (part 28).
4. **Fonts and output (parts 30–33)**: reading TFM files (part 30), the DVI format (part 31) and shipping
   out pages (part 32), and `hpack` and `vpack`, which package boxes (part 33).
5. **TeX's central algorithms**
   - Typesetting math (parts 34–36): `mlistToHlist`, which turns a math list into a horizontal list.
   - Alignment (part 37): `\halign` and `\valign`. Knuth himself calls it a "miracle".
   - Line breaking (parts 38–39): the Knuth–Plass algorithm, which looks at the whole paragraph to find
     the best set of breakpoints. `tryBreak` and delta nodes are at its heart.
   - Hyphenation (parts 40–43): Liang's patterns and the trie.
   - Page breaking (parts 44–45): `vertBreak`, the page builder `buildPage`, and the handling of
     insertions.
6. **Tying it all together (parts 46–51)**: the chief executive `mainControl` (part 46), building boxes
   and lists (parts 47–48), definitions and assignments (part 49), dumping format files (part 50), and
   the main program (part 51).

### From Pascal to Go

The conventions adopted in the translation are given at the beginning of the document (section 3) and in
the commentary of the sections concerned. The main ones are these.

- Identifiers follow Go's convention of camel case (the original's `get_next` is `getNext`, `end_of_TEX`
  is `endOfTEX`). To match them with the original, drop each underscore and capitalize the letter after
  it. `type`, which clashes with a keyword, became `typ`, and `print` and `error`, which hid built-in
  names, became `printStr` and `reportError`.
- TeX's integer types (`halfword`, `scaled`, `pointer`, and so on) are all aliases of `int32`.
- The original's field macro `link(p)` becomes a pair of functions, `link(p)` and `setLink(p, v)`.
- The variant record `memoryWord` becomes a struct with a separate field for each variant.
- `init…tini` is `if iniVersion {…}`, `stat…tats` is `if stat {…}`, and `debug…gubed` is `if debug {…}`.
- `goto endOfTEX` and `goto finalEnd`, which jump out of a procedure, become `panic`, and the main
  program catches them with `recover`.
- There is no string pool file (`TEX.POOL`) as in the original. Messages stay as Go string constants and
  are printed as they are; only a few constants that the original used as string numbers (such as
  `".tex"`) are put into the pool by INITEX.

## Building

You need the following.

- [Go](https://go.dev/) 1.27.2 or later (`go.mod`)
- The GWEB tools `gtangle` and `gweave` and their macros (`kotexgweb.tex`, `gwebmac.tex`)
- LuaTeX and TeX Live: for typesetting the document, and for the program to find TFM files and input
  files such as `plain.tex` through `kpsewhich`
- The tests also use `pltotf`, `dvitype` (both in TeX Live), `curl`, and `perl`
- [qpdf](https://qpdf.sourceforge.io/): moves the table of contents, which gweave puts at the end of the
  document, to the front
- `make check` uses `python3`, and `pdftotext` (poppler) if available
- The mini-index editions (`make twill`, `make twill-deco`, `make proof`) use `gtwill` and
  `gtwill-refsort` from [gtwill](https://github.com/sjnam/gtwill), and the macros `gtwimac.tex` and
  `gtproofmac.tex` (`make install` in the gtwill repository)

```sh
make            # builds build/tex and tex.pdf
make build      # program only: tex.gw → tex.go (gtangle) → build/tex (go build)
make pdf        # document only: tex.gw → tex.tex (gweave) → tex.pdf (luatex twice, qpdf moves the contents to the front)
make deco       # framed edition: tex.gw + tex-deco.ch → tex-deco.pdf (tex.pdf is left alone)
make twill      # mini-index edition: tex.gw + tex.bux → tex-twill.pdf (gtwill, luatex three times)
make twill-deco # mini-index and frame together: tex-twill-deco.pdf
make proof      # proof edition: prints each section's mini-index entries right after it → tex-proof.pdf
make pdfs       # remakes the four PDFs kept in the repository (tex.pdf, the framed and two mini-index editions) from scratch
make check      # counts typesetting warnings (Overfull, Underfull, ...) and silently broken typesetting; both must be 0
make test       # make vet, make story, and make trip (see Testing below) together
make help       # lists the rules
make clean      # removes what was built (the PDFs kept in the repository stay; make distclean also removes tests/trip/, downloaded from CTAN)
```

The four files `tex.pdf`, `tex-deco.pdf`, `tex-twill.pdf`, and `tex-twill-deco.pdf` are kept in the
repository so they can be read without building. So they must not disagree with `tex.gw`. If you change
`tex.gw` or a file used to typeset it (`tex-deco.ch`, `tex.bux`, and so on), remake them all with
`make pdfs` before committing, and commit them together. Git does not preserve file times, so make cannot
tell whether a PDF is out of date; that is why `make pdfs` always rebuilds from scratch. The proof edition
`tex-proof.pdf` is not kept in the repository.

The mini-index editions follow the way Knuth printed *TeX: The Program* with CTWILL. Each two-page spread
gets a collection of where, and as what, the identifiers on those two pages are defined. Names whose
meaning cannot be read from a definition (those that appear only in prose or comments, like the macros
of the original `tex.web`) get their meaning from `tex.bux`. Some entries of `tex.bux` carry section
numbers that must be updated when sections are added or removed; check them in the proof edition from
`make proof`, which page breaking does not obscure. The proof edition does not care about page layout, so
typesetting warnings there do not matter.

## Running

A single executable plays the role of both editions of the original, INITEX and VIRTEX. If the first
command-line argument is `-ini`, it works as INITEX. The other arguments become what was typed on the
first terminal line (after `**`) in the original.

First make the plain format (same as `make fmt`).

```sh
cd build
./tex -ini plain '\dump'          # reads plain.tex and makes plain.fmt
```

Then typeset a document with that format.

```sh
./tex '&plain' story '\end'       # yields story.dvi
```

Files are found as follows.

- **Input files**: first the current directory is searched. If the file is not there, the directories
  in the environment variable `TEXINPUTS` are searched, and if it is still not found, `kpsewhich` is
  asked.
- **TFM files**: the directories of `TEXFONTS` are searched. If the file is not there, it is looked up in
  a table made, the first time, by scanning the font directories reported by `kpsewhich -show-path=tfm`
  (the current directory first). Calling `kpsewhich` for each font costs about 0.1 s a time; with the
  table, making the plain format alone, which took more than 4 s, now takes 0.4 s. If the name is not in
  the table either, `kpsewhich` is asked, and failing that, the current directory is searched.
- **Format files**: `&plain` first looks for `plain.fmt` in the current directory, then in the
  directories of `TEXFORMATS`.
- **Paths**: the original separates directories only with `>` and `:`, but this translation also
  recognizes `/` as a directory separator. So `./tex '&plain' ../doc/paper` reads `../doc/paper.tex`, and
  the output goes to `paper.dvi` and `paper.log` in the current directory. Names with a directory are not
  looked up through `TEXINPUTS` or `kpsewhich`.

On an error, it asks at the terminal what to do next, as the original does. If standard input is not a
terminal, it stops with "End of file on the terminal", so when no interaction is wanted, put
`\batchmode` or `\nonstopmode` in the document. Pressing Ctrl-C while it runs stops it at a safe place
and asks what to do next, like the original's `interrupt`.

The date in the output is always noon on July 4, 1776, as in the original's `fixDateAndTime`.

## Testing

### Comparing with the real TeX

```sh
make story                  # tests/compare.sh story
tests/compare.sh name       # a plain TeX document that kpsewhich can find
```

This translation and TeX Live's `tex` each make their own plain format. With it, the same document is
typeset, and the two DVI files are decoded with `dvitype` and compared, leaving out the comment in the DVI
preamble, which contains the date. The DVI of `story.tex` is the same as the real TeX's.

### The TRIP test

```sh
make trip                   # summary only
tests/trip.sh -v            # shows all differences
```

TRIP is the "torture test" Knuth made to validate implementations of TeX. It drives nearly every feature
of TeX to extremes. `tests/trip.sh` follows the procedure of Appendix A of *tripman.tex* exactly.

1. The first time, it downloads Knuth's test files (`trip.tex`, `trip.pl`, and the reference results
   `tripin.log`, `trip.log`, `trip.typ`, and so on) from CTAN into `tests/trip/`.
2. It converts `trip.pl` to `trip.tfm` with `pltotf`.
3. It builds a test INITEX with the constants tripman requires: `memMin=memBot=1`,
   `memTop=memMax=3000`, `errorLine=64`, `halfErrorLine=32`, `maxPrintLine=72`. Only the constants in
   `tex.go`, extracted from `tex.gw`, are changed, so `tex.gw` is not touched.
4. The first run (`\input trip`) makes `tripin.log`, and the second run (` &trip  trip `) makes
   `trip.log`, `trip.dvi`, and `tripos.tex`.
5. It converts `trip.dvi` to `trip.typ` with `dvitype` and compares the results with the originals.

The results are left in `build/trip/`. The remaining differences are all ones that tripman allows.

| File | Difference | Reason |
| --- | --- | --- |
| All logs | First line | `(GWEB)` is appended to the banner |
| `tripin.log`, `tripin.fot`, `trip.log` | Number of strings and capacity | The original puts every string of the program into the pool (tripman 5(f), 5(d)) |
| `trip.log` | A few `glue set` values | Floating-point rounding (5(b)) |
| `trip.typ` | First line | TeX Live's DVItype appends something like `(TeX Live 2026)` to its banner |
| `trip.typ` | Three coordinates | Because of the glue rounding above (step 6) |
| `*.fot` | Input after `**` | The original echoes what is typed at the terminal, but here input comes through a pipe |

## Copyright and name

The copyright of the original `tex.web` belongs to Knuth (1982). The original's preamble permits changes
to it, provided that the changed file is not called `tex.web`. This translation is a separate file,
`tex.gw`.

Section 2 of the original asks that the banner be changed when the program is modified, so that when
problems arise it is clear which version is which, and that a modified system not be called simply
'TeX'. That name is reserved for implementations whose compatibility has been confirmed by the TRIP test.
So the banner of this translation is `This is TeX, Version 3.141592653 (GWEB)`.
