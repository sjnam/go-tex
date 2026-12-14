# TeX: the English GWEB edition

This is Donald Knuth's `tex.web` (version 3.141592653) translated into Go as a literate program, with
English commentary that follows Knuth's own.
Commentary and code live in one file, `tex.gw`, which yields both a document to read (`tex.pdf`) and
an executable (`build/tex`). This TeX passes Knuth's TRIP test.

The `main` branch is a faithful translation of the original; the `go-native` branch reworks it in idiomatic Go
for speed, and this `english` branch is its English edition. A 3911-page document takes 2.12 s with the
faithful version, 1.21 s with this one, and 1.55 s with TeX Live's `tex`. The typeset output (DVI) is the
same.

## Reading

Just open [tex.pdf](tex.pdf); there is no need to build it. There is also an edition with
[mini-indexes](tex-twill.pdf), and one with [mini-indexes and a frame around every page](tex-twill-deco.pdf).

The commentary is Knuth's, adapted to the Go code and extended where this version departs from the original.
The code keeps the original's structure and names (`get_next` becomes `getNext`), so you can follow it
alongside *TeX: The Program*. Section numbers differ because long sections were split. The code is the same,
token for token, as in the Korean edition on the `go-native` branch; [orig/names.tsv](orig/names.tsv) pairs
the original section names with the Korean ones.

To go straight to the algorithms: math typesetting is in parts 34–36, alignment in 37, line breaking in 38–39,
hyphenation in 40–43, and page breaking in 44–45.

## Building and running

You need Go 1.27.2 or later, GWEB (`gtangle`, `gweave`), and TeX Live. Typesetting the document also takes
`qpdf`, and the mini-indexes take [gtwill](https://github.com/sjnam/gtwill).

```sh
make                                      # build/tex and tex.pdf
make fmt                                  # build/plain.fmt
cd build && ./tex '&plain' story '\end'   # story.dvi
```

With `-ini` as the first argument it runs as INITEX. All other arguments are read as the first input line, as in
the original TeX, so TeX Live options such as `-interaction=` do not work.

To use it as the `tex` command, run `make install`, which installs into `~/.local/bin` (change it with `PREFIX`).
That directory must come before TeX Live's in your PATH.

## Making changes

```sh
make test       # go vet, story.tex against the real TeX, the TRIP test
make regress    # compare output with the faithful version (tag faithful)
make fuzz       # the same comparison on random inputs
make check      # count typesetting warnings (must be 0)
make pdfs       # rebuild the four PDFs kept in the repository
```

If you change a file used in typesetting (`tex.gw`, `tex-deco.ch`, `tex.bux`, and so on), run `make pdfs` before
committing and commit the PDFs too. `make help` lists the other rules, and the comments in the `tests/` scripts
describe the tests in detail (both in Korean).

## Copyright and name

The copyright of the original `tex.web` belongs to Knuth. He asked that modified files not be called `tex.web`
and that modified programs change their banner. So this file is `tex.gw`, and its banner says `(GWEB)`.
