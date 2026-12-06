# 한글 GWEB으로 옮긴 TeX (tex.gw)
#
#   make            프로그램(build/tex)과 문서(tex.pdf)를 만든다
#   make build      tex.gw에서 Go 소스를 뽑아(gtangle) build/tex를 만든다
#   make pdf        tex.gw를 조판해(gweave, luatex 두 번) tex.pdf를 만든다
#   make check      tex.pdf의 조판 경고와 조용히 깨진 조판을 센다(둘 다 0이어야 한다)
#   make fmt        build/plain.fmt를 만든다(INITEX로 plain.tex를 읽고 \dump)
#   make story      story.tex를 조판해 진짜 TeX의 DVI와 비교한다
#   make trip       커누스의 TRIP 테스트를 돌린다
#   make vet        tex.gw에서 뽑은 Go 소스와 퍼징 테스트를 go vet으로 살핀다
#   make test       vet, story, trip을 모두 돌린다
#   make regress    기준 판(BASE, 기본 faithful)의 TeX과 출력이 같은지 본다(메모리 통계는 가린다; trip을 먼저 돌린다)
#   make pgo        프로파일 기반 최적화에 쓸 default.pgo를 새로 만든다(리눅스가 아니면 docker)
#   make fuzz       기준 판의 TeX과 출력을 견주는 차등 퍼징을 FUZZTIME(기본 1m) 동안 돌린다
#   make install    tex 명령이 이 TeX을 부르게 한다(PREFIX, 기본 ~/.local)
#   make uninstall  make install로 설치한 것을 지운다
#   make clean      만든 것을 지운다(저장소에 두는 PDF는 남긴다)
#   make distclean  clean에 더해 CTAN에서 받아 둔 TRIP 파일(tests/trip/)까지 지운다
#   make deco       테두리에 액자를 두른 문서(tex-deco.pdf)를 만든다
#   make twill      쪽마다 미니 색인을 붙인 문서(tex-twill.pdf)를 gtwill로 만든다
#   make twill-deco 미니 색인과 액자를 함께 붙인 문서(tex-twill-deco.pdf)를 만든다
#   make proof      절마다 미니 색인 항목을 붙인 교정용 문서(tex-proof.pdf)를 만든다
#   make pdfs       저장소에 두는 PDF 네 가지를 모두 새로 만든다(tex.gw를 고쳤으면 커밋 전에)
#   make help       이 목록을 찍는다

BUILD = build

.PHONY: all build pdf check fmt vet story trip test regress pgo fuzz install uninstall clean distclean\
  deco twill twill-deco proof pdfs help

all: build pdf

tex.go: tex.gw
	gtangle tex.gw

# default.pgo가 있으면 go build가 저절로 그것으로 프로파일 기반 최적화를 한다
$(BUILD)/tex: tex.go go.mod $(wildcard default.pgo)
	@mkdir -p $(BUILD)
	go build -o $(BUILD)/tex .

build: $(BUILD)/tex

# 절 번호 참조(\secref)를 맞추려면 luatex를 두 번 돌려야 한다.
# gweave는 차례를 맨 끝에 두므로, qpdf로 차례를 맨 앞으로 옮긴다. 차례가 몇 쪽인지는
# tex.gw의 \topofcontents가 로그에 적어 둔 "TOC begins after page B"로 안다:
# B+1쪽부터 끝까지가 차례다.
# $(1)은 조판할 .tex 파일의 이름(곧 \jobname), $(2)는 바꿈 파일이다.
define weave
	$(if $(2),mkdir -p $(BUILD) && gweave -o $(BUILD) tex.gw $(2) && mv $(BUILD)/tex.tex $(1).tex,gweave tex.gw)
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(call movetoc,$(1))
endef

# $(1).pdf의 맨 끝에 있는 차례를 맨 앞으로 옮긴다.
define movetoc
	@b=$$(sed -n 's/^TOC begins after page \([0-9][0-9]*\)$$/\1/p' $(1).log); \
	test -n "$$b" || { echo "$(1).log에 차례의 시작 쪽이 없다" >&2; exit 1; }; \
	echo "qpdf $(1).pdf --pages $(1).pdf $$((b+1))-z,1-$$b -- $(1)-toc.pdf"; \
	qpdf $(1).pdf --pages $(1).pdf $$((b+1))-z,1-$$b -- $(1)-toc.pdf
	mv $(1)-toc.pdf $(1).pdf
endef

tex.pdf: tex.gw lion.pdf
	$(call weave,tex)

pdf: tex.pdf

check: tex.pdf
	@n=$$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' tex.log); \
	echo "조판 경고: $$n"; test $$n -eq 0
	@python3 tests/typeset-check.py

$(BUILD)/plain.fmt: $(BUILD)/tex
	cd $(BUILD) && ./tex -ini plain '\dump' </dev/null

fmt: $(BUILD)/plain.fmt

vet: tex.go
	go vet . ./tests/fuzz

story: $(BUILD)/tex
	tests/compare.sh story

trip:
	tests/trip.sh

test: vet story trip

# make regress와 make fuzz가 견줄 기준 판. 태그 faithful은 원본 tex.web을 충실히 옮긴 판,
# 곧 go-native가 갈라지기 직전의 커밋이다. 다른 커밋이나 브랜치와 견주려면 BASE=main처럼 준다.
BASE = faithful

regress: $(BUILD)/tex trip
	BASE=$(BASE) tests/regress.sh -t

pgo: tex.go
	tests/pgo.sh

# 차등 퍼징의 기준: 기준 판의 웹으로 만든 TeX. 웹의 이름은 기준 판이 쓰던 대로 둔다(faithful 판은
# .gw로 이름을 바꾸기 전이라 tex.w다). 기준마다 디렉터리를 따로 두므로 BASE를
# 바꾸면 새로 만든다. 브랜치 이름을 주었다면 그 브랜치가 움직여도 저절로 다시 만들지는 않으니
# build/ref-브랜치이름을 지운다.
# 기준 판에는 빠르기와 상관없는 수정 둘(문자 대응과 메모리 크기)을 입혀서 만든다(tests/refpatch.sh).
REF = $(BUILD)/ref-$(BASE)
$(REF)/tex:
	@mkdir -p $(REF)
	w=tex.gw; git cat-file -e $(BASE):$$w 2>/dev/null || w=tex.w; \
	git show $(BASE):$$w > $(REF)/$$w && cp go.mod $(REF)/ && \
	cd $(REF) && gtangle $$w >/dev/null && ../../tests/refpatch.sh tex.go && go build -o tex .

FUZZTIME = 1m
fuzz: $(BUILD)/tex $(REF)/tex
	TEXREF=$(CURDIR)/$(REF)/tex go test ./tests/fuzz -run=FuzzSame -fuzz=FuzzSame -fuzztime=$(FUZZTIME)

# 실행 파일과 그것으로 만든 plain 포맷은 $(TEXDIR)에 두고, $(BINDIR)/tex에는 TEXFORMATS를
# $(TEXDIR)로 놓고 그 실행 파일을 부르는 작은 스크립트를 둔다. TEXFORMATS는 TeX Live의
# 프로그램들도 쓰는 변수이므로 셸 전체에 놓지 않고 이 스크립트 안에서만 놓는다.
# $(BINDIR)이 PATH에서 TeX Live의 디렉터리보다 앞에 있어야 tex가 이것을 부른다.
PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin
TEXDIR = $(PREFIX)/share/gotex
MARK = installed by tex-the-program

install: $(BUILD)/tex
	@if [ -e $(BINDIR)/tex ] && ! grep -q '$(MARK)' $(BINDIR)/tex 2>/dev/null; then \
	  echo "$(BINDIR)/tex가 이미 있다. 이 저장소가 설치한 것이 아니므로 덮어쓰지 않는다." >&2; exit 1; fi
	mkdir -p $(BINDIR) $(TEXDIR)
	cp $(BUILD)/tex $(TEXDIR)/tex
	cd $(TEXDIR) && rm -f plain.fmt && ./tex -ini plain '\dump' </dev/null >/dev/null && rm -f plain.log
	printf '%s\n' '#!/bin/sh' '# $(MARK)' \
	  'TEXFORMATS="$(TEXDIR)" exec "$(TEXDIR)/tex" "$$@"' > $(BINDIR)/tex
	chmod +x $(BINDIR)/tex
	@echo "설치했다: $(BINDIR)/tex -> $(TEXDIR)/tex (셸에서 hash -r 한 뒤 which tex로 확인한다)"

uninstall:
	@if [ -e $(BINDIR)/tex ] && ! grep -q '$(MARK)' $(BINDIR)/tex 2>/dev/null; then \
	  echo "$(BINDIR)/tex는 이 저장소가 설치한 것이 아니므로 지우지 않는다." >&2; exit 1; fi
	rm -f $(BINDIR)/tex
	rm -rf $(TEXDIR)

# 액자를 두른 판은 tex-deco.pdf로 따로 만들어 tex.pdf를 건드리지 않는다
tex-deco.pdf: tex.gw tex-deco.ch lion.pdf decoframe.pdf
	$(call weave,tex-deco,tex-deco.ch)

deco: tex-deco.pdf

# 미니 색인을 붙인 판은 커누스가 TWILL로 TeX: The Program을 찍은 방식을 따른다. 도구는
# gtwill(https://github.com/sjnam/gtwill)이고, 미니 색인을 정렬하는 gtwill-refsort와
# 매크로 gtwimac.tex가 함께 깔려 있어야 한다(gtwill 저장소에서 make install).
# 도구 gtwill이 gweave 자리에 들어가고, luatex는 세 번 돈다. 첫 번째는 \secref가 쓰는
# .ref 파일을 얻으려고, 두 번째는 맞는 \secref로 쪽을 나누어 정렬하지 않은 미니 색인을
# .mref 파일에 쓰려고 돈다. 그것을 gtwill-refsort로 정렬한 .smref 파일을 세 번째가 읽는다.
# 지난번의 .smref 파일이 남아 있으면 앞의 두 번이 그것을 읽어 버리므로 먼저 지운다.
# 쪽 나누기가 바뀌므로 판을 고칠 때마다 처음부터 다시 만들어야 한다.
GTWILL ?= gtwill
GTWILL_REFSORT ?= gtwill-refsort

define twill
	mkdir -p $(BUILD) && $(GTWILL) -o $(BUILD) tex.gw $(2) && mv $(BUILD)/tex.tex $(1).tex
	rm -f $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(GTWILL_REFSORT) < $(1).mref > $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	@echo "$(1).pdf: 조판 경고 $$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $(1).log)"
	$(call movetoc,$(1))
endef

tex-twill.pdf: tex.gw tex.bux lion.pdf
	$(call twill,tex-twill)

twill: tex-twill.pdf

# 액자도 두르려면 tex-deco.ch를 그대로 쓴다. 거기서 \twillbackground를 \FrameBG로 둔다.
tex-twill-deco.pdf: tex.gw tex.bux tex-deco.ch lion.pdf decoframe.pdf
	$(call twill,tex-twill-deco,tex-deco.ch)

twill-deco: tex-twill-deco.pdf

# 결과물 PDF 네 가지는 누구나 빌드 없이 읽을 수 있게 저장소에 둔다. git은 파일의 시각을
# 지키지 않으므로 make가 낡았는지 알 수 없다. 그래서 늘 처음부터 다시 만든다.
PDFS = tex.pdf tex-deco.pdf tex-twill.pdf tex-twill-deco.pdf

pdfs:
	rm -f $(PDFS)
	$(MAKE) $(PDFS)

# 교정용 문서. gtwill -P는 쪽을 펼침면으로 짜지 않고, 절마다 그 절이 미니 색인에 보탤 항목을
# 바로 뒤에 찍는다. tex.bux의 절 번호가 맞는지, 미니 색인에 `???'로 나올 이름이 없는지를
# 쪽 나누기에 가려지기 전에 여기서 확인한다. 쪽 배치는 신경 쓰지 않은 판이므로 Underfull
# 경고가 나도 상관없다. \secref 때문에 luatex는 두 번 돈다.
tex-proof.pdf: tex.gw tex.bux lion.pdf
	mkdir -p $(BUILD) && $(GTWILL) -P -o $(BUILD) tex.gw && mv $(BUILD)/tex.tex tex-proof.tex
	luatex --interaction=nonstopmode tex-proof.tex >/dev/null
	luatex --interaction=nonstopmode tex-proof.tex >/dev/null

proof: tex-proof.pdf

help:
	@sed -n 's/^#   //p' $(firstword $(MAKEFILE_LIST))

clean:
	rm -rf $(BUILD) tex.go tex.tex tex.log tex.toc tex.ref tex.idx tex.scn\
	  tex-deco.tex tex-deco.log tex-deco.toc tex-deco.ref\
	  tex-twill.tex tex-twill.log tex-twill.toc tex-twill.ref tex-twill.mref tex-twill.smref\
	  tex-twill-deco.tex tex-twill-deco.log tex-twill-deco.toc tex-twill-deco.ref\
	  tex-twill-deco.mref tex-twill-deco.smref\
	  tex-proof.tex tex-proof.log tex-proof.pdf tex-proof.toc tex-proof.ref tex-proof.mref

distclean: clean
	rm -rf tests/trip
