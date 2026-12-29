# TeX: the Korean GWEB edition

This is Donald Knuth's `tex.web` (version 3.141592653) translated into Korean and Go as a literate program.
Commentary and code live in one file, `tex.gw`, which yields both a document to read (`tex.pdf`) and
an executable (`build/tex`). This TeX passes Knuth's TRIP test.

`tex.gw` is a faithful translation of the original. The change file `go-native.ch` turns it into a second
edition that reworks it in idiomatic Go for speed, with goroutines, maps, methods, and `unsafe`. A 3911-page
document takes 2.10 s with the faithful edition, 1.18 s with the go-native one, and 1.55 s with TeX Live's `tex`.
The typeset output (DVI) is the same.

## Reading

Just open [tex.pdf](tex.pdf); there is no need to build it. There are also editions with
[a frame around every page](tex-deco.pdf), [mini-indexes](tex-twill.pdf), and [both](tex-twill-deco.pdf).
The go-native edition is [tex-native.pdf](tex-native.pdf); what it changes, and why, is told right after
section 1.

The commentary is in Korean, but the code keeps the original's structure and names (`get_next` becomes
`getNext`), so you can follow it alongside *TeX: The Program*. Section numbers differ because long sections
were split; [orig/names.tsv](orig/names.tsv) pairs the English section names with the Korean ones.

To go straight to the algorithms: math typesetting is in parts 34–36, alignment in 37, line breaking in 38–39,
hyphenation in 40–43, and page breaking in 44–45.

## Building and running

You need Go 1.27.2 or later, GWEB (`gtangle`, `gweave`), and TeX Live. The mini-indexes take
[gtwill](https://github.com/sjnam/gtwill).

```sh
make                                      # both programs and both documents
make fmt                                  # build/plain.fmt
cd build && ./tex '&plain' story '\end'   # story.dvi
```

The faithful edition is built in the top directory as `build/tex`. The go-native edition is tangled and built
in `build/native/` as `build/native/tex`, so that the two `tex.go` files do not mix; `make native` and
`make native-pdf` build just that edition.

With `-ini` as the first argument it runs as INITEX. All other arguments are read as the first input line, as in
the original TeX, so TeX Live options such as `-interaction=` do not work.

To use the go-native edition as the `tex` command, run `make install`, which installs into `~/.local/bin`
(change it with `PREFIX`). That directory must come before TeX Live's in your PATH.

## Making changes

```sh
make test       # go vet, story.tex against the real TeX, the TRIP test, for both editions
make regress    # compare the output of the go-native edition with the faithful one
make fuzz       # the same comparison on random inputs
make check      # count typesetting warnings in both documents (must be 0)
make pdfs       # rebuild the five PDFs kept in the repository
```

A fix that belongs to both editions goes into `tex.gw`; a change for speed goes into `go-native.ch`. If you
change a file used in typesetting (`tex.gw`, `go-native.ch`, `tex-deco.ch`, `tex.bux`, `go-native.bux`, and
so on), run `make pdfs` before committing and commit the PDFs too. `make help` lists the other rules, and the
comments in the `tests/` scripts describe the tests in detail (both in Korean).

## Copyright and name

The copyright of the original `tex.web` belongs to Knuth. He asked that modified files not be called `tex.web`
and that modified programs change their banner. So this file is `tex.gw`, and its banner says `(GWEB)`.
