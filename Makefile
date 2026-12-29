# 한글 GWEB으로 옮긴 TeX (tex.gw)
#
# tex.gw는 원본 tex.web을 충실히 옮긴 판이다. 거기에 변경 파일 go-native.ch를 입히면 Go답게
# 빠르게 고친 판(go-native)이 된다. 앞의 것은 맨 위에서, 뒤의 것은 build/native/에서 만든다.
#
#   make              두 판의 프로그램(build/tex, build/native/tex)과 문서(tex.pdf, tex-native.pdf)를 만든다
#   make build        tex.gw에서 Go 소스를 뽑아(gtangle) build/tex를 만든다
#   make native       tex.gw에 go-native.ch를 입혀 build/native/tex를 만든다
#   make pdf          tex.gw를 조판해(gweave, luatex) tex.pdf를 만든다
#   make native-pdf   go-native 판을 조판해 tex-native.pdf를 만든다
#   make check        두 문서의 조판 경고와 조용히 깨진 조판을 센다(모두 0이어야 한다)
#   make fmt          build/plain.fmt를 만든다(INITEX로 plain.tex를 읽고 \dump)
#   make story        story.tex를 두 판으로 조판해 저마다 진짜 TeX의 DVI와 비교한다
#   make trip         커누스의 TRIP 테스트를 두 판으로 돌린다
#   make vet          두 판의 Go 소스와 퍼징 테스트를 go vet으로 살핀다
#   make test         vet, story, trip을 모두 돌린다
#   make regress      go-native 판의 출력이 충실한 판과 같은지 본다(메모리 통계는 가린다; trip을 먼저 돌린다)
#   make pgo          go-native 판의 프로파일 기반 최적화에 쓸 go-native.pgo를 새로 만든다(리눅스가 아니면 docker)
#   make fuzz         두 판의 출력을 견주는 차등 퍼징을 FUZZTIME(기본 1m) 동안 돌린다
#   make install      tex 명령이 go-native 판의 TeX을 부르게 한다(PREFIX, 기본 ~/.local)
#   make uninstall    make install로 설치한 것을 지운다
#   make clean        만든 것을 지운다(저장소에 두는 PDF는 남긴다)
#   make distclean    clean에 더해 CTAN에서 받아 둔 TRIP 파일(tests/trip/)까지 지운다
#   make deco         테두리에 액자를 두른 문서(tex-deco.pdf)를 만든다
#   make twill        쪽마다 미니 색인을 붙인 문서(tex-twill.pdf)를 gtwill로 만든다
#   make twill-deco   미니 색인과 액자를 함께 붙인 문서(tex-twill-deco.pdf)를 만든다
#   make native-twill go-native 판에 미니 색인을 붙인 문서(tex-native-twill.pdf)를 만든다
#   make proof        절마다 미니 색인 항목을 붙인 교정용 문서(tex-proof.pdf)를 만든다
#   make pdfs         저장소에 두는 PDF 다섯 가지를 모두 새로 만든다(tex.gw나 go-native.ch를 고쳤으면 커밋 전에)
#   make help         이 목록을 찍는다

BUILD = build
NATIVE = $(BUILD)/native

.PHONY: all build native pdf native-pdf check fmt vet story trip test regress pgo fuzz install uninstall\
  clean distclean deco twill twill-deco native-twill proof pdfs help

all: build native pdf native-pdf

tex.go: tex.gw
	gtangle tex.gw

$(BUILD)/tex: tex.go go.mod
	@mkdir -p $(BUILD)
	go build -o $(BUILD)/tex .

build: $(BUILD)/tex

# go-native 판은 tex.gw와 go-native.ch를 build/native/에 옮겨 놓고 거기서 뽑는다. gweave와 gtwill은
# 웹 옆의 tex.go를 Go 타입 검사기로 살피므로(아래 tex.pdf 규칙의 설명), 두 판의 tex.go가 섞이지
# 않도록 디렉터리를 나눈다. build/native는 같은 모듈 안의 다른 패키지 디렉터리이므로 맨 위의
# go.mod를 그대로 쓴다. 프로파일 go-native.pgo는 그 디렉터리에 default.pgo로 놓아 go build가
# 저절로 쓰게 한다. 맨 위에 default.pgo로 두면 충실한 판의 빌드에도 걸리기 때문이다.
$(NATIVE)/tex.go: tex.gw go-native.ch $(wildcard go-native.pgo)
	@mkdir -p $(NATIVE)
	cp tex.gw go-native.ch $(NATIVE)/
	$(if $(wildcard go-native.pgo),cp go-native.pgo $(NATIVE)/default.pgo,rm -f $(NATIVE)/default.pgo)
	cd $(NATIVE) && gtangle tex.gw go-native.ch

$(NATIVE)/tex: $(NATIVE)/tex.go go.mod
	go build -o $(NATIVE)/tex ./$(NATIVE)

native: $(NATIVE)/tex

# 절 번호 참조(\secref)를 맞추려면 luatex를 두 번 돌려야 한다.
# $(1)은 조판할 .tex 파일의 이름(곧 \jobname), $(2)는 gweave에 줄 웹과 바꿈 파일이다.
# $(2)가 비어 있으면 tex.gw만 맨 위에서 조판한다.
define weave
	$(if $(2),mkdir -p $(BUILD) && gweave -o $(BUILD) $(2) && mv $(BUILD)/tex.tex $(1).tex,gweave tex.gw)
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(call lastrun,$(1))
endef

# 마지막 조판. tex.gw는 차례를 맨 앞에 찍는데, 그 차례는 지난번 조판이 남긴 $(1).toc에서
# 온다. 이번 조판이 새로 쓴 $(1).toc가 그것과 다르면 차례의 쪽 번호가 어긋났으니 한 번 더
# 돌린다. 차례가 몇 쪽이든 본문은 1쪽부터이므로, 그 한 번으로 본문의 쪽은 바뀌지 않는다.
define lastrun
	@cp $(1).toc $(1).toc.old
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	@cmp -s $(1).toc.old $(1).toc || { echo "$(1).toc가 바뀌어 한 번 더 조판한다"; \
	  luatex --interaction=nonstopmode $(1).tex >/dev/null; }
	@rm -f $(1).toc.old
endef

# gweave와 gtwill은 웹 옆의 tex.go를 Go 타입 검사기로 살펴 타입은 굵게, 다른 패키지에서
# 가져온 상수는 타자체로 찍는다.
# tex.go가 없으면 아무 말 없이 그 일을 건너뛰므로, 문서를 짜는 규칙은 모두 tex.go를 먼저
# 만든다. 새로 뽑았다고 문서까지 다시 짤 까닭은 없으니 순서만 정하는 선행 조건(|)으로 둔다.
tex.pdf: tex.gw texlion.pdf | tex.go
	$(call weave,tex)

pdf: tex.pdf

tex-native.pdf: tex.gw go-native.ch texlion.pdf | $(NATIVE)/tex.go
	$(call weave,tex-native,$(NATIVE)/tex.gw $(NATIVE)/go-native.ch)

native-pdf: tex-native.pdf

check: tex.pdf tex-native.pdf
	@s=0; for j in tex tex-native; do \
	  n=$$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $$j.log); \
	  echo "$$j.pdf 조판 경고: $$n"; s=$$((s+n)); done; test $$s -eq 0
	@r=0; python3 tests/typeset-check.py tex tex.gw || r=1; \
	  python3 tests/typeset-check.py tex-native tex.gw go-native.ch || r=1; exit $$r

$(BUILD)/plain.fmt: $(BUILD)/tex
	cd $(BUILD) && ./tex -ini plain '\dump' </dev/null

fmt: $(BUILD)/plain.fmt

vet: tex.go $(NATIVE)/tex.go
	go vet . ./$(NATIVE) ./tests/fuzz

story: $(BUILD)/tex $(NATIVE)/tex
	tests/compare.sh story
	tests/compare.sh -n story

trip:
	tests/trip.sh
	tests/trip.sh -n

test: vet story trip

regress: $(BUILD)/tex $(NATIVE)/tex trip
	tests/regress.sh -t

pgo: $(NATIVE)/tex.go
	tests/pgo.sh

FUZZTIME = 1m
fuzz: $(BUILD)/tex $(NATIVE)/tex
	TEXOURS=$(CURDIR)/$(NATIVE)/tex TEXREF=$(CURDIR)/$(BUILD)/tex \
	  go test ./tests/fuzz -run=FuzzSame -fuzz=FuzzSame -fuzztime=$(FUZZTIME)

# 실행 파일과 그것으로 만든 plain 포맷은 $(TEXDIR)에 두고, $(BINDIR)/tex에는 TEXFORMATS를
# $(TEXDIR)로 놓고 그 실행 파일을 부르는 작은 스크립트를 둔다. TEXFORMATS는 TeX Live의
# 프로그램들도 쓰는 변수이므로 셸 전체에 놓지 않고 이 스크립트 안에서만 놓는다.
# $(BINDIR)이 PATH에서 TeX Live의 디렉터리보다 앞에 있어야 tex가 이것을 부른다.
# 설치하는 것은 빠른 go-native 판이다.
PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin
TEXDIR = $(PREFIX)/share/gotex
MARK = installed by tex-the-program

install: $(NATIVE)/tex
	@if [ -e $(BINDIR)/tex ] && ! grep -q '$(MARK)' $(BINDIR)/tex 2>/dev/null; then \
	  echo "$(BINDIR)/tex가 이미 있다. 이 저장소가 설치한 것이 아니므로 덮어쓰지 않는다." >&2; exit 1; fi
	mkdir -p $(BINDIR) $(TEXDIR)
	cp $(NATIVE)/tex $(TEXDIR)/tex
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
tex-deco.pdf: tex.gw tex-deco.ch texlion.pdf decoframe.pdf | tex.go
	$(call weave,tex-deco,tex.gw tex-deco.ch)

deco: tex-deco.pdf

# 미니 색인을 붙인 판은 커누스가 TWILL로 TeX: The Program을 찍은 방식을 따른다. 도구는
# gtwill(https://github.com/sjnam/gtwill)이고, 미니 색인을 정렬하는 gtwill-refsort와
# 매크로 gtwimac.tex가 함께 깔려 있어야 한다(gtwill 저장소에서 make install).
# 도구 gtwill이 gweave 자리에 들어가고, luatex는 세 번 돈다. 첫 번째는 \secref가 쓰는
# .ref 파일을 얻으려고, 두 번째는 맞는 \secref로 쪽을 나누어 정렬하지 않은 미니 색인을
# .mref 파일에 쓰려고 돈다. 그것을 gtwill-refsort로 정렬한 .smref 파일을 세 번째가 읽는다.
# 지난번의 .smref 파일이 남아 있으면 앞의 두 번이 그것을 읽어 버리므로 먼저 지운다.
# 쪽 나누기가 바뀌므로 판을 고칠 때마다 처음부터 다시 만들어야 한다.
# $(2)는 gtwill에 줄 웹과 바꿈 파일이다.
GTWILL ?= gtwill
GTWILL_REFSORT ?= gtwill-refsort

define twill
	mkdir -p $(BUILD) && $(GTWILL) -o $(BUILD) $(2) && mv $(BUILD)/tex.tex $(1).tex
	rm -f $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(GTWILL_REFSORT) < $(1).mref > $(1).smref
	$(call lastrun,$(1))
	@echo "$(1).pdf: 조판 경고 $$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $(1).log)"
endef

tex-twill.pdf: tex.gw tex.bux texlion.pdf | tex.go
	$(call twill,tex-twill,tex.gw)

twill: tex-twill.pdf

# 액자도 두르려면 tex-deco.ch를 그대로 쓴다. 거기서 \twillbackground를 \FrameBG로 둔다.
tex-twill-deco.pdf: tex.gw tex.bux tex-deco.ch texlion.pdf decoframe.pdf | tex.go
	$(call twill,tex-twill-deco,tex.gw tex-deco.ch)

twill-deco: tex-twill-deco.pdf

# go-native 판은 절 번호가 다르므로 미니 색인의 보탬 파일도 따로 go-native.bux로 둔다.
# gtwill은 그것을 웹 옆의 tex.bux로 찾는다(맨 위의 tex.bux보다 먼저).
$(NATIVE)/tex.bux: go-native.bux
	@mkdir -p $(NATIVE)
	cp go-native.bux $@

tex-native-twill.pdf: tex.gw go-native.ch $(NATIVE)/tex.bux texlion.pdf | $(NATIVE)/tex.go
	$(call twill,tex-native-twill,$(NATIVE)/tex.gw $(NATIVE)/go-native.ch)

native-twill: tex-native-twill.pdf

# 결과물 PDF 다섯 가지는 누구나 빌드 없이 읽을 수 있게 저장소에 둔다. git은 파일의 시각을
# 지키지 않으므로 make가 낡았는지 알 수 없다. 그래서 늘 처음부터 다시 만든다.
PDFS = tex.pdf tex-deco.pdf tex-twill.pdf tex-twill-deco.pdf tex-native.pdf

pdfs:
	rm -f $(PDFS)
	$(MAKE) $(PDFS)

# 교정용 문서. gtwill -P는 쪽을 펼침면으로 짜지 않고, 절마다 그 절이 미니 색인에 보탤 항목을
# 바로 뒤에 찍는다. tex.bux의 절 번호가 맞는지, 미니 색인에 `???'로 나올 이름이 없는지를
# 쪽 나누기에 가려지기 전에 여기서 확인한다. 쪽 배치는 신경 쓰지 않은 판이므로 Underfull
# 경고가 나도 상관없다. \secref 때문에 luatex는 두 번 돈다.
tex-proof.pdf: tex.gw tex.bux texlion.pdf | tex.go
	mkdir -p $(BUILD) && $(GTWILL) -P -o $(BUILD) tex.gw && mv $(BUILD)/tex.tex tex-proof.tex
	luatex --interaction=nonstopmode tex-proof.tex >/dev/null
	luatex --interaction=nonstopmode tex-proof.tex >/dev/null

proof: tex-proof.pdf

help:
	@sed -n 's/^#   //p' $(firstword $(MAKEFILE_LIST))

clean:
	rm -rf $(BUILD) tex.go tex.tex tex.log tex.toc tex.ref tex.idx tex.scn\
	  tex-deco.tex tex-deco.log tex-deco.toc tex-deco.ref\
	  tex-native.tex tex-native.log tex-native.toc tex-native.ref\
	  tex-twill.tex tex-twill.log tex-twill.toc tex-twill.ref tex-twill.mref tex-twill.smref\
	  tex-twill-deco.tex tex-twill-deco.log tex-twill-deco.toc tex-twill-deco.ref\
	  tex-twill-deco.mref tex-twill-deco.smref\
	  tex-native-twill.tex tex-native-twill.log tex-native-twill.toc tex-native-twill.ref\
	  tex-native-twill.mref tex-native-twill.smref\
	  tex-proof.tex tex-proof.log tex-proof.pdf tex-proof.toc tex-proof.ref tex-proof.mref

distclean: clean
	rm -rf tests/trip
