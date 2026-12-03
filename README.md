# TeX: 한글 GWEB 판

[English](README.en.md)

도널드 커누스의 `tex.web`(판 3.141592653)을 한글과 Go로 옮긴 문학적 프로그램이다.
설명과 코드가 모두 `tex.gw` 한 파일에 있고, 여기서 읽을 문서(`tex.pdf`)와 실행 파일(`build/tex`)이
함께 나온다. 이 TeX은 커누스의 TRIP 테스트를 통과한다.

`main` 가지는 원본을 충실히 옮긴 판이고, 이 `go-native` 가지는 그것을 Go답게 고쳐 빠르게 한 판이다.
3911쪽 문서를 조판하는 데 충실한 판은 2.12초, 이 판은 1.21초, TeX Live의 `tex`는 1.55초 걸린다.
조판 결과(DVI)는 같다.

## 읽기

빌드하지 않고 [tex.pdf](tex.pdf)를 바로 읽으면 된다. 쪽마다 [액자를 두른 판](tex-deco.pdf),
[미니 색인을 붙인 판](tex-twill.pdf), [둘 다 한 판](tex-twill-deco.pdf)도 있다.

부와 절의 짜임새는 원본을 따르므로 *TeX: The Program*과 나란히 놓고 읽을 수 있다. 다만 긴 절을 나눈 탓에
절 번호는 다르니, 절 이름 대응표 [orig/names.tsv](orig/names.tsv)로 맞추어 본다. 식별자는 `get_next`를
`getNext`로 쓰는 식으로 바꾸었다.

알고리즘부터 보고 싶다면 수식 조판은 34–36부, 정렬은 37부, 줄 나누기는 38–39부,
하이픈 넣기는 40–43부, 쪽 나누기는 44–45부에 있다.

## 빌드와 실행

Go 1.27.2 이상, GWEB(`gtangle`, `gweave`), TeX Live가 필요하다. 문서를 조판하려면 `qpdf`도 있어야 하고,
미니 색인에는 [gtwill](https://github.com/sjnam/gtwill)을 쓴다.

```sh
make                                      # build/tex와 tex.pdf
make fmt                                  # build/plain.fmt
cd build && ./tex '&plain' story '\end'   # story.dvi
```

첫 인자로 `-ini`를 주면 INITEX가 된다. 나머지 인자는 원본 TeX처럼 첫 입력 줄로 읽으므로,
`-interaction=` 같은 TeX Live의 옵션은 쓸 수 없다.

`tex` 명령으로 쓰려면 `make install`로 `~/.local/bin`에 설치한다(`PREFIX`로 바꿀 수 있다).
이 디렉터리가 PATH에서 TeX Live보다 앞에 있어야 한다.

## 고치기

```sh
make test       # go vet, story.tex를 진짜 TeX과 비교, TRIP 테스트
make regress    # 충실한 판(꼬리표 faithful)과 출력 비교
make fuzz       # 같은 비교를 무작위 입력으로
make check      # 조판 경고 수(0이어야 한다)
make pdfs       # 저장소에 둔 PDF 네 가지를 새로 만든다
```

조판에 쓰는 파일(`tex.gw`, `tex-deco.ch`, `tex.bux` 따위)을 고쳤으면 커밋하기 전에 `make pdfs`를 돌려
PDF도 함께 커밋한다. 나머지 규칙은 `make help`에, 테스트의 자세한 내용은 `tests/`의 스크립트 주석에 있다.

## 저작권과 이름

원본 `tex.web`의 저작권은 커누스에게 있다. 커누스는 고친 파일에 `tex.web`이라는 이름을 쓰지 말고,
고친 프로그램은 배너를 바꾸라고 했다. 그래서 이 파일은 `tex.gw`이고, 배너에는 `(GWEB)`이 붙는다.
