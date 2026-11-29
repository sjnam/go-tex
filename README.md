# TeX: 한글 GWEB 판

[English](README.en.md)

도널드 커누스(Donald E. Knuth)의 조판 프로그램 TeX의 문학적 프로그램 `tex.web`(판 3.141592653)을
한글과 Go로 옮긴 것이다. 원본은 영어 설명과 Pascal 코드로 되어 있는데, 이 번역은 설명을 한글로,
코드를 Go로 바꾸어 GWEB(Go로 쓰는 WEB)의 `.gw` 파일 하나(`tex.gw`)에 담았다.

옮긴 목적은 TeX을 온전히 이해하는 것, 특히 그 안에 담긴 알고리즘들을 깊이 읽는 것이다.
그래서 원본에 될 수 있는 대로 충실하게 옮겼다.

- 원본의 절, 절 이름, 프로시저와 변수 이름, 프로그램의 짜임새를 그대로 따른다.
  커누스의 책 *TeX: The Program*(Computers & Typesetting, Volume B)과 나란히 놓고 읽을 수 있다.
- 문서는 커누스가 처음부터 GWEB과 Go로 쓴 것처럼 서술했다. Pascal에만 해당하는 설명은 걷어 내고,
  Go로 옮기면서 달라진 점은 따로 떼지 않고 해당하는 절의 설명에 녹여 넣었다. TeX의 역사와
  커누스의 농담은 그대로 두었다.
- 같은 `tex.gw`에서 사람이 읽을 문서(`tex.pdf`, 약 880쪽)와 실제로 돌아가는 프로그램(`build/tex`)이
  함께 나온다. 이 프로그램은 실제 TeX처럼 작동하고, 커누스의 TRIP 테스트도 통과한다(아래 참조).
- 이 `go-native` 가지의 프로그램은 Go의 기능(고루틴과 통로, `unsafe`로 흉내 낸 공용체 따위)을
  아낌없이 써서 빠르게 했다(`tex.gw`의 2절). 원본을 충실히 옮긴 판은 `main` 가지에 있다. 조판 결과(DVI)와 로그는 원본을 충실히 옮긴 판(꼬리표 `faithful`)과 같고, 메모리를 쓰는 순서에 달린 통계 숫자와
  오류 메시지의 문맥만 다를 수 있다. `tex.web`의 본문을 여덟 번 되풀이한 3911쪽 문서가 2.12초에서 1.21초로 줄어, TeX Live의
  `tex`(1.55초)보다 빠르다.

## 파일

| 파일 | 내용 |
| --- | --- |
| `tex.gw` | 번역 본문. 모든 것이 여기서 나온다 |
| `tex.pdf` | 조판한 번역 문서. 빌드하지 않고 바로 읽을 수 있게 저장소에 둔다 |
| `tex-deco.pdf`, `tex-twill.pdf`, `tex-twill-deco.pdf` | 모양이 다른 판(아래 빌드) |
| `lion.pdf` | `tex.pdf` 1쪽의 왼쪽 아래에 넣는 사자 그림 |
| `tex-deco.ch` | 쪽마다 액자를 두르는 바꿈 파일(`make deco`, `make twill-deco`) |
| `decoframe.pdf` | `tex-deco.ch`가 쪽마다 까는 액자 그림 |
| `tex.bux` | 미니 색인을 만들 때 gtwill이 읽는, 산문과 주석에만 나오는 이름들의 의미(`make twill`) |
| `Makefile` | 빌드, 조판, 테스트(`make help`로 규칙 목록을 본다) |
| `go.mod` | Go 모듈 정의 |
| `default.pgo` | `go build`가 프로파일 기반 최적화에 쓰는 CPU 프로파일(`make pgo`로 새로 만든다) |
| `tests/trip.sh` | TRIP 테스트 |
| `tests/compare.sh` | 문서 하나를 진짜 TeX과 함께 조판해 DVI를 비교한다 |
| `tests/regress.sh` | 꼬리표 `faithful`의 판과 출력이 같은지 본다(메모리 통계는 가린다; `make regress`) |
| `tests/refpatch.sh` | 기준 판을 만들 때 빠르기와 상관없는 수정 둘(256개 입력 문자, 오백만 낱말 메모리)을 입힌다 |
| `tests/fuzz/` | 같은 비교를 무작위 입력으로 하는 차등 퍼징(`make fuzz`) |
| `tests/pgo.sh` | `default.pgo`를 만든다 |
| `tests/typeset-check.py` | `tex.pdf`에서 오류 없이 조용히 깨진 조판(악센트가 된 따옴표, 잘못 끊긴 수 따위)을 찾는다 |
| `orig/tex.web` | 옮긴 원본(CTAN의 3.141592653) |
| `orig/names.tsv` | 원본의 영어 절 이름과 한글 절 이름의 대응표 |

## 읽기 안내

### 문서의 모양

저장소에 있는 `tex.pdf`를 읽으면 된다. 빌드할 필요가 없다. 원본처럼 55부(part)로 되어 있고, 각 부는 번호 붙은
절(section)로 이루어진다. 절마다 설명(TeX 부분)과 코드(Go 부분)가 함께 있다. 코드 안의
`⟨…⟩`는 다른 절에 정의된 코드 조각을 그 자리에 끼워 넣는다는 뜻이고, 그 정의가 있는 절 번호가
함께 찍힌다.

이 번역은 쪽 넘김을 깔끔하게 하려고 긴 절을 몇 개로 나누기도 하고, 정의와 코드를 따로 두려고 절을
보태기도 했다. 그래서 절 번호가 원본과 어긋난다(원본 1380절, 번역 1538절). 원본이나
*TeX: The Program*과 맞추어 볼 때는 절 이름(`orig/names.tsv`)과 찾아보기를 쓰면 된다. 마지막 부인
찾아보기에서는 식별자와 오류 메시지가 쓰인 모든 절을 찾을 수 있다.

본문에서 다른 절을 가리킬 때는 절 번호를 직접 적지 않고, 그 절의 설명 첫머리에 `\seclabel{이름}`을
두고 가리키는 곳에 `\secref{이름}`이라고 쓴다. 그러면 절을 나누거나 보태어 번호가 바뀌어도 참조가
저절로 따라간다(조판을 두 번 해야 한다).

### 어디서부터 읽을까

커누스는 처음부터 차례로 읽기를 권한다. 앞부분에서 만든 도구를 뒤에서 쓰기 때문이다. 처음 읽는다면
다음 순서가 무난하다.

1. **기초 (1–8부)**: 문자 집합, 입출력, 문자열 풀, 오류 처리, `scaled`(2^-16 pt 단위) 고정 소수점
   산술. 7부의 `badness` 계산은 줄 나누기와 쪽 나누기의 바탕이다.
2. **자료 구조 (9–23부)**: 거대한 배열 `mem` 하나에서 노드를 할당하는 방식(9부), 상자·글루·커닝 노드의
   모양(10부), 의미 둥지(16부), 등가물 표 `eqtb`와 그룹 단위의 저장과 복원(17–19부), 해시 표(18부).
3. **입력과 매크로 (24–29부)**: 토큰과 토큰 목록, 훑개 `getNext`(24부), 매크로 펼치기(25부),
   수와 치수 읽기(26부), 조건문(28부).
4. **글꼴과 출력 (30–33부)**: TFM 파일 읽기(30부), DVI 형식(31부)과 쪽 내보내기(32부),
   상자를 꾸리는 `hpack`과 `vpack`(33부).
5. **TeX의 핵심 알고리즘들**
   - 수식 조판 (34–36부): 수식 목록을 가로 목록으로 바꾸는 `mlistToHlist`.
   - 정렬 (37부): `\halign`과 `\valign`. 커누스 자신이 "기적"이라고 부른다.
   - 줄 나누기 (38–39부): 문단 전체를 보고 가장 좋은 나눔점들을 찾는 커누스–플래스 알고리즘.
     `tryBreak`와 델타 노드가 핵심이다.
   - 하이픈 넣기 (40–43부): 리앙(Liang)의 패턴과 트라이(trie).
   - 쪽 나누기 (44–45부): `vertBreak`와 쪽 조립기 `buildPage`, 삽입물 처리.
6. **전체를 묶는 곳 (46–51부)**: 주 제어 루틴 `mainControl`(46부), 상자와 목록 만들기(47–48부),
   정의와 대입(49부), 포맷 파일의 덤프(50부), 주 프로그램(51부).

### Pascal에서 Go로

옮기면서 정한 관례는 문서의 첫 부분(5절)과 해당 절의 설명에 적혀 있다. 대표적인 것만 들면 다음과 같다.

- 식별자는 Go의 관례대로 낙타 표기로 썼다(원본의 `get_next`는 `getNext`, `end_of_TEX`는 `endOfTEX`).
  원본과 맞추어 볼 때는 밑줄을 빼고 그 다음 글자를 대문자로 바꾸면 된다. 예약어와 겹치는
  `type`은 `typ`가, 내장 이름을 가리던 `print`와 `error`는 `printStr`와 `reportError`가 되었다.
- TeX의 정수형(`halfword`, `scaled`, `pointer` 따위)은 모두 `int32`의 별칭이다.
- 원본의 필드 매크로 `link(p)`는 함수 `link(p)`와 `setLink(p, v)`의 짝이 된다.
- 변형 레코드 `memoryWord`는 TeX Live처럼 모든 변형을 8바이트에 겹쳐 놓은 구조체다. Go에는 공용체가
  없으므로 `unsafe`로 흉내 낸다. 진짜 필드는 `x.sc` 하나이고, 나머지는 `x.hh().rh`, `x.qqqq().b0()`,
  `*x.gr()`처럼 메서드로 꺼낸다.
- `init…tini`는 `if iniVersion {…}`, `stat…tats`는 `if stat {…}`, `debug…gubed`는 `if debug {…}`이다.
- 프로시저 바깥으로 가는 `goto endOfTEX`나 `goto finalEnd`는 `panic`이 되고, 주 프로그램이
  `recover`로 받는다.
- 원본의 문자열 풀 파일(`TEX.POOL`)은 없다. 메시지는 Go의 문자열 상수로 남아 그대로 찍히고,
  원본에서 문자열 번호로 쓰이던 상수 몇 개(`".tex"` 따위)만 INITEX가 풀에 넣는다.

## 빌드

필요한 것은 다음과 같다.

- [Go](https://go.dev/) 1.27.2 이상(`go.mod`)
- GWEB 도구 `gtangle`, `gweave`와 그 매크로(`kotexgweb.tex`, `gwebmac.tex`)
- LuaTeX와 TeX Live: 문서를 조판할 때, 그리고 프로그램이 TFM 파일과 `plain.tex` 같은 입력 파일을
  `kpsewhich`로 찾을 때 쓴다
- 테스트에는 `pltotf`, `dvitype`(TeX Live에 들어 있다), `curl`, `perl`도 쓴다. `make regress`와
  `make pgo`는 `orig/tex.web`을 조판하려고 TeX Live의 `weave`도 쓰고, `make pgo`는 리눅스가 아니면
  `docker`도 쓴다
- [qpdf](https://qpdf.sourceforge.io/): gweave가 문서 맨 끝에 두는 차례를 맨 앞으로 옮긴다
- `make check`에는 `python3`를 쓰고, 있으면 `pdftotext`(poppler)도 쓴다
- 미니 색인을 붙인 판(`make twill`, `make twill-deco`, `make proof`)에는
  [gtwill](https://github.com/sjnam/gtwill)의 `gtwill`, `gtwill-refsort`와 매크로 `gtwimac.tex`,
  `gtproofmac.tex`를 쓴다(gtwill 저장소에서 `make install`)

```sh
make            # build/tex와 tex.pdf를 만든다
make build      # 프로그램만: tex.gw → tex.go(gtangle) → build/tex(go build)
make pdf        # 문서만: tex.gw → tex.tex(gweave) → tex.pdf(luatex 두 번, qpdf로 차례를 맨 앞에)
make deco       # 쪽마다 액자를 두른 판: tex.gw + tex-deco.ch → tex-deco.pdf(tex.pdf는 그대로 둔다)
make twill      # 쪽마다 미니 색인을 붙인 판: tex.gw + tex.bux → tex-twill.pdf(gtwill, luatex 세 번)
make twill-deco # 미니 색인과 액자를 함께 붙인 판: tex-twill-deco.pdf
make proof      # 교정용 판: 절마다 미니 색인 항목을 바로 뒤에 찍는다 → tex-proof.pdf
make pdfs       # 저장소에 두는 PDF 네 가지(tex.pdf와 액자판, 미니 색인판 둘)를 처음부터 모두 새로 만든다
make check      # 조판 경고(Overfull, Underfull 따위)와 조용히 깨진 조판의 수를 센다. 둘 다 0이어야 한다
make test       # make vet, make story, make trip(아래 테스트)을 함께 돌린다
make help       # 규칙 목록을 찍는다
make clean      # 만든 것을 지운다(저장소에 두는 PDF는 남긴다. make distclean은 CTAN에서 받아 둔 tests/trip/까지 지운다)
```

`tex.pdf`, `tex-deco.pdf`, `tex-twill.pdf`, `tex-twill-deco.pdf` 네 가지는 빌드하지 않고 읽을 수 있게
저장소에 둔다. 그러니 `tex.gw`와 어긋나지 않아야 한다. `tex.gw`나 그것을 조판하는 데 쓰는 파일(`tex-deco.ch`,
`tex.bux` 따위)을 고쳤으면, 커밋하기 전에 `make pdfs`로 모두 새로 만들어 함께 커밋한다. git은 파일의 시각을
지키지 않아 make가 PDF가 낡았는지 알 수 없으므로, `make pdfs`는 늘 처음부터 다시 만든다. 교정용
`tex-proof.pdf`는 저장소에 두지 않는다.

미니 색인을 붙인 판은 커누스가 CTWILL로 *TeX: The Program*을 찍은 방식을 따른다. 펼친 두 쪽마다
그 두 쪽에 나오는 식별자가 어디서 무엇으로 정의되었는지를 모아 붙인다. 정의에서 의미를 읽어 낼
수 없는 이름(원본 `tex.web`의 매크로처럼 산문이나 주석에만 나오는 것)은 `tex.bux`가 의미를 준다.
`tex.bux`의 몇몇 항목에는 절 번호가 붙어 있어 절이 늘거나 줄면 함께 고쳐야 하는데, 쪽 나누기에 가려지지
않은 `make proof`의 교정용 판에서 확인하면 된다. 교정용 판은 쪽 배치를 신경 쓰지 않으므로 조판 경고가
나도 상관없다.

## 실행

실행 파일 하나가 원본의 두 판, 곧 INITEX와 VIRTEX 노릇을 함께 한다. 명령줄의 첫 인자가 `-ini`이면
INITEX로 작동한다. 그 밖의 인자들은 원본에서 터미널의 첫 줄(`**` 뒤)로 입력하던 것이 된다.

먼저 plain 포맷을 만든다(`make fmt`와 같다).

```sh
cd build
./tex -ini plain '\dump'          # plain.tex를 읽어 plain.fmt를 만든다
```

그 다음 그 포맷으로 문서를 조판한다.

```sh
./tex '&plain' story '\end'       # story.dvi가 나온다
```

파일은 다음과 같이 찾는다.

- **입력 파일**: 먼저 현재 디렉터리에서 찾는다. 없으면 환경 변수 `TEXINPUTS`의 디렉터리들에서 찾고,
  그래도 없으면 배포판의 파일 색인에서 찾는다.
- **TFM 파일**: `TEXFONTS`의 디렉터리들에서 찾는다. 없으면 배포판의 파일 색인에서 찾는다.
- **배포판의 파일 색인**: TeX은 시작하자마자 고루틴을 띄워, `kpsewhich`에게서 `tex`와 `tfm`의 검색
  경로를 받고 배포판의 파일 목록 데이터베이스(`ls-R`)를 여러 고루틴으로 나누어 읽는다. 그동안 TeX은
  포맷을 읽고 조판을 시작한다. 같은 이름이 검색 경로의 한 원소 안에 여럿 있거나 이름을 찾지 못하면
  그 이름만 `kpsewhich`에게 직접 묻는다. 그러니 고르는 파일은 늘 `kpsewhich`와 같다. 파일마다
  `kpsewhich`를 부르면 한 번에 0.1초쯤 드는데(그때마다 `ls-R`을 처음부터 읽는다), 이렇게 바꾸고
  나서 plain 포맷을 만드는 데 0.38초 걸리던 것이 0.02초로, `story.tex`는 0.09초에서 0.01초로 줄었다.
- **포맷 파일**: `&plain`은 먼저 현재 디렉터리의 `plain.fmt`를 찾고, 없으면 `TEXFORMATS`의 디렉터리들에서 찾는다.
- **경로**: 원본은 `>`와 `:`로만 디렉터리를 가르지만, 이 번역은 `/`도 디렉터리 구분자로 알아본다.
  그래서 `./tex '&plain' ../doc/paper`라고 하면 `../doc/paper.tex`를 읽고, 출력은 현재 디렉터리의
  `paper.dvi`와 `paper.log`가 된다. 디렉터리가 붙은 이름은 `TEXINPUTS`나 `kpsewhich`로 찾지 않는다.

오류가 나면 원본처럼 터미널에서 다음 동작을 묻는다. 표준 입력이 터미널이 아니면 "End of file on the
terminal"로 멈추니, 대화가 필요 없을 때는 문서에 `\batchmode`나 `\nonstopmode`를 쓴다.
실행 중에 Ctrl-C를 누르면 원본의 `interrupt`처럼 안전한 곳에서 멈추고 다음 동작을 묻는다.

출력의 날짜는 원본의 `fixDateAndTime`처럼 늘 1776년 7월 4일 정오다.

### `tex` 명령으로 설치하기

```sh
make install                # ~/.local/bin/tex가 이 TeX을 부른다
make install PREFIX=~/opt   # 다른 곳에 설치한다
make uninstall              # 설치한 것을 지운다
```

`make install`은 실행 파일과 그것으로 만든 plain 포맷을 `$PREFIX/share/gotex`에 두고, `$PREFIX/bin/tex`에는
`TEXFORMATS`를 그 디렉터리로 놓고 실행 파일을 부르는 작은 스크립트를 둔다. 그래서 `&plain` 없이
`tex story`라고만 해도 plain 포맷을 읽는다. 이 포맷은 TeX Live의 것과 형식이 달라 서로 읽을 수 없으므로
kpsewhich로 찾지 않는다. `TEXFORMATS`는 TeX Live의 프로그램들도 쓰는 변수라서 셸 전체가 아니라 이 스크립트
안에서만 놓는다.

`$PREFIX/bin`이 PATH에서 TeX Live의 디렉터리(`/Library/TeX/texbin` 따위)보다 앞에 있어야 `tex`가 이것을
부른다. 설치한 뒤에는 셸에서 `hash -r`을 하고 `which tex`로 확인한다. 바뀌는 것은 `tex` 명령 하나뿐이고,
`latex`나 `pdftex` 같은 TeX Live의 다른 프로그램은 그대로다. 이 TeX은 TeX Live의 `-interaction=`이나
`-output-directory` 같은 옵션을 모른다. 맨 앞의 `-ini` 말고는 원본 TeX처럼 인자를 첫 입력 줄로 읽는다.
`$PREFIX/bin/tex`가 이미 있는데 이 저장소가 설치한 것이 아니면, `make install`도 `make uninstall`도 그것을
건드리지 않고 멈춘다. 실행 파일을 새로 빌드하면 포맷의 형식이 바뀌었을 수 있으니 `make install`을 다시 한다.

## 테스트

### 진짜 TeX과 비교하기

```sh
make story                  # tests/compare.sh story
tests/compare.sh 문서이름    # kpsewhich로 찾을 수 있는 plain TeX 문서
```

이 번역과 TeX Live의 `tex`가 각자 plain 포맷을 만든다. 그 포맷으로 같은 문서를 조판한 다음,
두 DVI를 `dvitype`으로 풀어 비교한다. 날짜가 들어 있는 DVI 머리의 주석은 빼고 비교한다.
`story.tex`의 DVI는 진짜 TeX의 것과 같다.

### 원본을 충실히 옮긴 판과 비교하기

```sh
make regress                # make trip을 돌린 다음 tests/regress.sh -t
make regress BASE=main      # 다른 가지나 커밋과 견준다(tests/regress.sh라면 BASE=main tests/regress.sh)
```

이 가지의 프로그램은 원본에 충실하게 옮긴 판(`main` 가지)에서 갈라져 나와, 이식성 대신 Go의 기능을
마음껏 써서 빠르게 한 것이다(`tex.gw`의 2절). 처음에는 무엇을 고치든 출력이 한 바이트도 달라져서는 안 된다는 조건을 두었다가 2026년 11월 14일에 풀었다.
지금까지 일부러 달라지게 둔 것은 메모리 통계 셋(아직 손대지 않은 낱말의 수, 포맷에 내보낸 낱말의 수, 쓴 낱말의
최댓값)과 오류 메시지의 문맥(아래의 토큰 들여다보기)이고, 견줄 때는 통계를 가리고 들여다보기를 끈다. 나머지가 같은지 보려고 갈라지기 직전의 충실한 판에 꼬리표 `faithful`을 붙여 두고 그 커밋의 `tex.w`(`.gw`로 이름을 바꾸기 전이다)로 기준 TeX을 따로 만들어 출력을
견준다. 견주는 것은 TRIP 테스트가 남기는 파일 일곱 개, plain 포맷을 만들 때의 터미널 출력과 로그,
그리고 세 문서(`story.tex`, `orig/tex.web`을 weave한 536쪽 문서, 그 본문을 여덟 번 되풀이한
3911쪽 문서)의 DVI와 로그와 터미널 출력이다. `-t`를 주면 걸린 시간도 견준다.

### 차등 퍼징

```sh
make fuzz                   # 1분 동안 (FUZZTIME=10m 따위로 바꿀 수 있다)
go test ./tests/fuzz        # 씨앗 입력만
```

`tests/fuzz`는 Go의 퍼징으로 plain TeX 입력을 만들어, `faithful` 판의 `tex.w`로 만든
TeX(`build/ref-faithful/tex`)과 지금의 TeX에 함께 넣고, 터미널 출력과 남긴 파일(DVI, 로그,
`\openout`으로 쓴 파일)이 같은지 본다(메모리 통계는 여기서도 가린다). `make fuzz BASE=main`처럼 기준을 바꿀 수도
있다. 쪽 내보내기를 비동기식으로 못 박은 실행도 DVI와 쓴 파일을 견준다. TeX은 한 프로세스에서 되풀이해
돌릴 수 없으므로 입력마다 실행 파일을 띄운다. macOS에서는 `sandbox-exec`로 가두어, 무작위 입력이 작업 디렉터리
밖에 파일을 쓰지 못하게 한다. 다른 결과가 나오면 그 입력이 `tests/fuzz/testdata/fuzz/FuzzSame/`에 남는다.

### 프로파일 기반 최적화

```sh
make pgo                    # tests/pgo.sh: default.pgo를 새로 만든다
TEXCPUPROFILE=cpu.pprof build/tex '&plain' 문서 '\end'   # 아무 문서나 CPU 프로파일을 뜬다
```

저장소 맨 위의 `default.pgo`는 Go 컴파일러의 프로파일 기반 최적화(PGO)에 쓰는 CPU 프로파일이다.
`go build`가 저절로 읽는다. `tests/pgo.sh`는 plain 포맷을 만들 때와 3911쪽 문서를 조판할 때의
프로파일을 합쳐 이 파일을 만든다. 코드를 크게 고친 뒤에는 다시 만들어 두는 것이 좋다. macOS에서는
Go의 CPU 프로파일러가 표본을 마지막 시스템 호출에 잘못 붙이므로, 리눅스가 아니면 도커 컨테이너
안에서 프로파일을 뜬다.

### 쪽 내보내기 고루틴

TeX은 쪽을 내보낼 때 상자를 훑는 일은 본체에서 하고, DVI 바이트를 만드는 일은 따로 도는 고루틴에게
맡긴다. `\tracingstats`가 양수인 쪽은 예전처럼 본체에서 바로 내보낸다. 환경 변수 `TEXDVI`를
`sync`나 `async`로 주면 한쪽으로 못 박을 수 있다. `tests/regress.sh`는 TRIP 테스트를 `TEXDVI=async`로도
돌리고, 536쪽 문서를 `TEXDVI=sync`로도 조판해 둘 다 기준과 같은지 본다.

### 토큰 들여다보기

TeX은 토큰을 하나 읽어 보고 바라던 것이 아니면 되돌려 놓는 일을 자주 한다. 이 가지의 프로그램은 될 수 있으면 읽지 않고
들여다보기만 한다(`tex.gw`의 `peekUnexpandable`). 조판 결과는 같지만, 되돌린 토큰이 입력 스택에 따로 쌓이지 않으므로
오류 메시지의 문맥에서 `<to be read again>` 줄이 빠질 수 있다. 환경 변수 `TEXPEEK=off`를 주면 이 지름길을 끈다.
`tests/trip.sh`와 차등 퍼징의 주된 실행은 문맥까지 견주려고 끄고 돌리며, 켠 채로는 DVI와 쓴 파일을 견준다.

### TRIP 테스트

```sh
make trip                   # 요약만
tests/trip.sh -v            # 차이를 모두 보인다
```

TRIP은 커누스가 TeX의 구현을 검증하려고 만든 "고문 테스트"다. TeX의 거의 모든 기능을 극단적인
경우까지 몰아붙인다. `tests/trip.sh`는 *tripman.tex* 부록 A의 절차를 그대로 따른다.

1. 처음 한 번, 커누스가 배포한 테스트 파일(`trip.tex`, `trip.pl`, 그리고 결과 원본인 `tripin.log`,
   `trip.log`, `trip.typ` 따위)을 CTAN에서 `tests/trip/`로 받는다.
2. `trip.pl`을 `pltotf`로 `trip.tfm`으로 바꾼다.
3. tripman이 요구하는 상수로 테스트용 INITEX를 만든다. `memMin=memBot=1`, `memTop=memMax=3000`,
   `errorLine=64`, `halfErrorLine=32`, `maxPrintLine=72`이다. `tex.gw`에서 뽑은 `tex.go`의 상수만 바꾸므로
   `tex.gw`는 건드리지 않는다.
4. 첫 실행(`\input trip`)으로 `tripin.log`를 만들고, 둘째 실행(` &trip  trip `)으로 `trip.log`,
   `trip.dvi`, `tripos.tex`를 만든다.
5. `trip.dvi`를 `dvitype`으로 `trip.typ`로 바꾸고, 결과들을 원본과 비교한다.

결과는 `build/trip/`에 남는다. 지금 남는 차이는 모두 tripman이 허용하는 것들이다.

| 파일 | 차이 | 까닭 |
| --- | --- | --- |
| 모든 로그 | 첫 줄 | 배너에 `(GWEB)`이 붙는다 |
| `tripin.log`, `tripin.fot`, `trip.log` | 문자열 수와 용량 | 원본은 프로그램의 모든 문자열을 풀에 넣는다(tripman 5(f), 5(d)) |
| `trip.log` | `glue set` 값 몇 개 | 부동 소수점 반올림(5(b)) |
| `trip.typ` | 첫 줄 | TeX Live의 DVItype은 배너에 `(TeX Live 2026)` 따위를 붙인다 |
| `trip.typ` | 좌표 세 개 | 위의 글루 반올림 때문(6단계) |
| `*.fot` | `**` 뒤의 입력 | 원본은 터미널이 친 글자를 되비추지만, 여기서는 파이프로 입력한다 |

## 저작권과 이름

원본 `tex.web`의 저작권은 커누스에게 있다(1982). 원본 머리말은 원본을 고치는 것을 허락하되,
고친 파일의 이름이 `tex.web`이 아니어야 한다고 정해 두었다. 이 번역은 `tex.gw`라는 별개의 파일이다.

원본 §2는 프로그램을 고치면 문제가 생겼을 때 어느 판인지 알 수 있도록 배너를 바꾸라고 하고,
고친 시스템은 그냥 ‘TeX’이라고 부르지 말라고 한다. 그 이름은 TRIP 테스트로 호환성을 확인한
구현을 위한 것이다. 그래서 이 번역의 배너는 `This is TeX, Version 3.141592653 (GWEB)`이다.
