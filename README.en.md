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
- The same `tex.gw` yields both a document for people to read (`tex.pdf`, about 880 pages) and a program
  that actually runs (`build/tex`). The program works like the real TeX and passes Knuth's TRIP test
  (see below).
- The program on this `go-native` branch has been made fast by using Go's features freely (goroutines
  and channels, a union emulated with `unsafe`, and so on; section 2 of `tex.gw`). The faithful
  translation of the original is on the `main` branch. The typeset output (DVI) and the logs are the same
  as those of the faithful translation (tag `faithful`); only statistics that depend on the order in
  which memory is used, and the context shown in error messages, may differ. A 3911-page document that
  repeats the body of `tex.web` eight times went from 2.12 s to 1.21 s, faster than TeX Live's `tex`
  (1.55 s).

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
| `lion.pdf` | The lion placed at the lower left of page 1 of `tex.pdf` |
| `tex-deco.ch` | Change file that puts a frame around every page (`make deco`, `make twill-deco`) |
| `decoframe.pdf` | The frame that `tex-deco.ch` lays under every page |
| `tex.bux` | Meanings, read by gtwill when making the mini-indexes, of names that appear only in prose and comments (`make twill`) |
| `Makefile` | Building, typesetting, testing (`make help` lists the rules) |
| `go.mod` | Go module definition |
| `default.pgo` | CPU profile that `go build` uses for profile-guided optimization (remade by `make pgo`) |
| `tests/trip.sh` | The TRIP test |
| `tests/compare.sh` | Typesets a document with the real TeX as well and compares the DVI files |
| `tests/regress.sh` | Checks that the output is the same as that of the edition tagged `faithful` (memory statistics are masked; `make regress`) |
| `tests/refpatch.sh` | When building the reference edition, applies two changes unrelated to speed (256 input characters, five million words of memory) |
| `tests/fuzz/` | Differential fuzzing that makes the same comparison on random inputs (`make fuzz`) |
| `tests/pgo.sh` | Makes `default.pgo` |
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
sections in the original, 1538 in the translation). To match it against the original or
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

The conventions adopted in the translation are given at the beginning of the document (section 5) and in
the commentary of the sections concerned. The main ones are these.

- Identifiers follow Go's convention of camel case (the original's `get_next` is `getNext`, `end_of_TEX`
  is `endOfTEX`). To match them with the original, drop each underscore and capitalize the letter after
  it. `type`, which clashes with a keyword, became `typ`, and `print` and `error`, which hid built-in
  names, became `printStr` and `reportError`.
- TeX's integer types (`halfword`, `scaled`, `pointer`, and so on) are all aliases of `int32`.
- The original's field macro `link(p)` becomes a pair of functions, `link(p)` and `setLink(p, v)`.
- The variant record `memoryWord` is, as in TeX Live, a struct that overlays all variants in 8 bytes. Go
  has no unions, so they are emulated with `unsafe`. The only real field is `x.sc`; the others are taken
  out by methods, as in `x.hh().rh`, `x.qqqq().b0()`, and `*x.gr()`.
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
- The tests also use `pltotf`, `dvitype` (both in TeX Live), `curl`, and `perl`. `make regress` and
  `make pgo` also use TeX Live's `weave` to typeset `orig/tex.web`, and `make pgo` uses `docker` when not
  on Linux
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
  in the environment variable `TEXINPUTS` are searched, and if it is still not found, the distribution's
  file index is searched.
- **TFM files**: the directories of `TEXFONTS` are searched. If the file is not there, the distribution's
  file index is searched.
- **The distribution's file index**: as soon as it starts, TeX launches a goroutine that gets the search
  paths for `tex` and `tfm` from `kpsewhich` and reads the distribution's file list database (`ls-R`),
  split among several goroutines. Meanwhile TeX reads its format and starts typesetting. If a name occurs
  more than once within one element of a search path, or is not found, only that name is asked of
  `kpsewhich` directly. So the file chosen is always the one `kpsewhich` would choose. Calling
  `kpsewhich` for each file costs about 0.1 s a time (it reads `ls-R` from scratch each time); after this
  change, making the plain format went from 0.38 s to 0.02 s, and `story.tex` from 0.09 s to 0.01 s.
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

### Installing as the `tex` command

```sh
make install                # ~/.local/bin/tex runs this TeX
make install PREFIX=~/opt   # installs elsewhere
make uninstall              # removes what was installed
```

`make install` puts the executable and the plain format made with it in `$PREFIX/share/gotex`, and puts in
`$PREFIX/bin/tex` a small script that sets `TEXFORMATS` to that directory and runs the executable. So
`tex story` reads the plain format even without `&plain`. This format file is laid out differently from TeX
Live's and neither can read the other, so it is not looked up through kpsewhich. `TEXFORMATS` is also
used by TeX Live's programs, so it is set only inside this script, not for the whole shell.

`$PREFIX/bin` must come before TeX Live's directory (`/Library/TeX/texbin` or the like) in PATH for `tex`
to run this one. After installing, do `hash -r` in the shell and check with `which tex`. Only the `tex`
command changes; `latex`, `pdftex`, and the other TeX Live programs stay as they are. This TeX does not
know TeX Live options such as `-interaction=` or `-output-directory`. Apart from a leading `-ini`, it reads
its arguments as the first input line, as the original TeX does. If `$PREFIX/bin/tex` already exists and
was not installed by this repository, both `make install` and `make uninstall` stop without touching it.
After rebuilding the executable, run `make install` again, since the format's layout may have changed.

## Testing

### Comparing with the real TeX

```sh
make story                  # tests/compare.sh story
tests/compare.sh name       # a plain TeX document that kpsewhich can find
```

This translation and TeX Live's `tex` each make their own plain format. With it, the same document is
typeset, and the two DVI files are decoded with `dvitype` and compared, leaving out the comment in the DVI
preamble, which contains the date. The DVI of `story.tex` is the same as the real TeX's.

### Comparing with the faithful translation

```sh
make regress                # runs make trip, then tests/regress.sh -t
make regress BASE=main      # compares with another branch or commit (with tests/regress.sh, BASE=main tests/regress.sh)
```

The program on this branch branched off from the faithful translation of the original (the `main`
branch) and was made fast by using Go's features freely instead of aiming at portability (section 2 of
`tex.gw`). At first the condition was that no change could alter the output by a single byte; that
condition was relaxed on November 14, 2026. What has been allowed to differ so far is three memory
statistics (the number of words not yet touched, the number of words dumped to the format, and the
maximum number of words used) and the context of error messages (token peeking, below); when comparing,
the statistics are masked and peeking is turned off. To check that everything else is the same, the
faithful edition just before the branch point is tagged `faithful`, and a reference TeX is built
separately from that commit's `tex.w` (from before the rename to `.gw`) and its output compared. What is
compared: the seven files left by the TRIP test, the terminal output and log of making the plain format,
and the DVI, log, and terminal output of three documents (`story.tex`, the 536-page document made by
weaving `orig/tex.web`, and a 3911-page document that repeats its body eight times). With `-t` it also
compares the time taken.

### Differential fuzzing

```sh
make fuzz                   # for 1 minute (change with FUZZTIME=10m and the like)
go test ./tests/fuzz        # seed inputs only
```

`tests/fuzz` uses Go's fuzzing to make plain TeX inputs, feeds them both to the TeX built from the `tex.w`
of the `faithful` edition (`build/ref-faithful/tex`) and to the current TeX, and checks that the terminal
output and the files left behind (DVI, log, and files written with `\openout`) are the same (memory
statistics are masked here too). The reference can be changed, as in `make fuzz BASE=main`. A run with
page shipping pinned to asynchronous also compares the DVI and the written files. TeX cannot be run
repeatedly within one process, so an executable is started for each input. On macOS it is confined with
`sandbox-exec` so that random inputs cannot write files outside the working directory. If the results
differ, the input is kept in `tests/fuzz/testdata/fuzz/FuzzSame/`.

### Profile-guided optimization

```sh
make pgo                    # tests/pgo.sh: remakes default.pgo
TEXCPUPROFILE=cpu.pprof build/tex '&plain' document '\end'   # takes a CPU profile of any document
```

`default.pgo` at the top of the repository is the CPU profile used for the Go compiler's profile-guided
optimization (PGO). `go build` reads it automatically. `tests/pgo.sh` makes this file by merging the
profiles taken while making the plain format and while typesetting the 3911-page document. It is a good
idea to remake it after large changes to the code. On macOS, Go's CPU profiler wrongly attributes samples
to the last system call, so when not on Linux the profile is taken inside a Docker container.

### The page-shipping goroutine

When TeX ships out a page, the main body walks the boxes, and a separate goroutine produces the DVI
bytes. Pages with a positive `\tracingstats` are shipped out directly by the main body, as before.
Setting the environment variable `TEXDVI` to `sync` or `async` pins it to one way. `tests/regress.sh` also
runs the TRIP test with `TEXDVI=async` and typesets the 536-page document with `TEXDVI=sync`, and checks
that both agree with the reference.

### Token peeking

TeX often reads a token to look at it and puts it back if it is not what it wanted. The program on this
branch, where it can, only peeks at the token without reading it (`peekUnexpandable` in `tex.gw`). The
typeset output is the same, but since the token put back is not pushed separately onto the input stack,
the `<to be read again>` line may be missing from the context of error messages. Setting the environment
variable `TEXPEEK=off` turns this shortcut off. `tests/trip.sh` and the main run of differential fuzzing
turn it off so as to compare the context as well; with it on, they compare the DVI and the written files.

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
