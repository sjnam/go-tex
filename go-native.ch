go-native.ch: tex.gw를 Go답게 빠르게 고친 판(go-native)으로 바꾸는 변경 파일

tex.gw는 커누스의 tex.web을 한글과 Go로 충실히 옮긴 것이다. 이 변경 파일은 거기에
고루틴과 채널, 맵, 메서드, unsafe 패키지까지 Go가 주는 것을 아낌없이 써서 빠르게
만든 판을 덧댄다. 무엇을 왜 고쳤는지는 이 파일이 tex.gw의 1절 바로 뒤에 넣는 절들에
적어 두었다.

    gtangle tex.gw go-native.ch     Go 소스(tex.go)를 뽑는다
    gweave tex.gw go-native.ch      문서(tex.tex)를 짠다

Makefile은 충실한 판의 tex.go와 섞이지 않도록 build/native/에서 이 일을 한다
(make native, make native-pdf).

변경마다 붙은 [부.절]은 tex.gw의 부와 절 번호이고, l.은 tex.gw의 줄 번호다.
변경 밖의 글은 GWEB이 읽지 않고 건너뛴다.

@x [0.0] l.96
@s os.File int
@y
@s os.File int
@s sync.WaitGroup int
@z

@x [1.1] l.104
이 프로그램이 가장 먼저 바라는 것은 \TeX의 알고리즘을 될 수 있는 대로 또렷하게 보여 주는
일이다. 그러다 보니 컴파일러가 이 프로그램을 어떤 기계어로 옮기든 썩 효율적인 코드가
나오지는 않을 수도 있다. 그래도 조금만 고치면 여러 운영 환경에서 효율적으로 돌아가도록
다듬을 수 있게 짜 두었다. 이렇게 유연할 수 있는 것은 이 문서를 \.{GWEB}으로 썼기
때문이다. \.{GWEB}의 이름 있는 절과 변경 파일을 쓰면, 필요한 손질은 대부분 프로그램
본문을 건드리지 않고도 할 수 있다. 다른 언어로 반쯤 자동으로 옮기는 것도 어렵지 않은데,
아래 프로그램이 \GO/에만 있는 별난 기능을 그리 많이 쓰지 않기 때문이다.
@y
이 프로그램이 바라는 것은 두 가지다. 하나는 \TeX의 알고리즘을 될 수 있는 대로 또렷하게
보여 주는 일이고, 다른 하나는 \GO/에서 될 수 있는 대로 빠르게 도는 일이다. 두 번째를 위해
아래 프로그램은 \GO/에만 있는 별난 기능을 아낌없이 쓴다. 고루틴과 채널로 일을 나누어 동시에
하고, 맵과 메서드는 물론 \.{unsafe} 패키지도 마다하지 않는다. 그러니 이 프로그램을 다른 언어로
옮기기는 쉽지 않을 것이다. 그래도 알고리즘이 흐려지지는 않는다. 이 문서를 \.{GWEB}으로 썼기
때문이다. 빠르게 하려고 덧댄 장치는 \.{GWEB}의 이름 있는 절에 따로 담아 그 자리에서 설명할 수
있으므로, 알고리즘의 줄기는 그대로 드러난다. 무엇을 덧대든 조판 결과는 한 바이트도 달라지지 않는다.
@z

@x [1.1] l.122
\saveimageresource height 1.5in {texlion.pdf}\useimageresource\lastsavedimageresourceindex
@y
\saveimageresource height 1.5in {texlion.pdf}\useimageresource\lastsavedimageresourceindex

@ \seclabel{go-native}이 판은 실험이다. 원본 \.{tex.web}은 이식성을 무엇보다 앞세워,
어느 언어로든 쉽게 옮길 수 있도록 웬만한 고급 언어에 다 있는 기능만 썼다. 이 번역도 처음에는 그
뜻을 따랐고, 그렇게 옮긴 판이 \.{tex.gw}다. 나는 그
반대를 해 보았다(2026년 10월 31일). 고루틴과 채널, 맵, 메서드, \.{unsafe} 패키지까지, \GO/가 주는 것은
무엇이든 써서 이 프로그램을 될 수 있는 대로 빠르게 만드는 것이다. 조건은 딱 하나, 결과가 한
바이트도 달라지지 않는 것이다. DVI 파일과 로그 파일과 터미널 출력이 원본을 충실히 옮긴 판이
내놓던 것과 똑같아야 하고, \.{TRIP} 시험의 결과도 그래야 한다. 포맷 파일만은 예외다. 포맷 파일의
형식은 원래 구현마다 다르니 얼마든지 바꿔도 된다. 앞으로 이 프로그램을 고칠 때도 이 조건은
그대로다. 결과가 좋아서 한동안은 \.{main} 브랜치에 합쳐 두었지만, 원본을 충실히 옮긴 판이
\.{main} 브랜치로 남는 편이 이 번역의 뜻에 맞아서 \.{go-native} 브랜치로 다시 떼어 냈다(2026년 11월 14일).
그런데 브랜치를 둘 두니 두 판에 함께 해야 할 손질, 이를테면 용어를 고치는 일을 늘 두 번 해야 했다.
그래서 이 판을 변경 파일 \.{go-native.ch}로 바꾸어 \.{main} 브랜치에 다시 합쳤다(2026년 12월 29일).
\.{tex.gw}만 읽으면 원본을 충실히 옮긴 판이 나오고, \.{go-native.ch}와 함께 읽으면 이 판이 나온다.
\.{WEB}의 변경 파일은 본래 이런 손질을 하라고 있는 것이다.

결과가 정말 같은지는 \.{tests/regress.sh}로 확인한다. 이 스크립트는 같은 \.{tex.gw}에서 변경 파일
없이 뽑은 프로그램, 곧 원본을 충실히 옮긴 판을 기준으로 삼아, 두 프로그램의 출력을 바이트 단위로
견준다. 브랜치가 갈라져 있던 동안에는 바꾸기 직전의 커밋에 붙인 태그 \.{faithful}의 \.{tex.w}로 기준
프로그램을 만들었다.

해 보니 \TeX의 본체에는 동시에 돌릴 틈이 거의 없다. 토큰 하나가 뒤따르는 모든 것의 뜻을 바꿀
수 있고(\.{\\catcode}나 \.{\\def}를 생각해 보라), 메모리를 어떤 순서로 쓰는지가 로그 파일의
통계에 그대로 드러나며, \.{\\write}는 쪽을 내보내는 바로 그 순간에 전개되기 때문이다. 그래서
고루틴은 본체의 가장자리에서 일한다. 고친 곳은 다음과 같다.
\smallskip
\item{$\bullet$} 배포판에서 파일을 찾는 색인을 고루틴들이 만든다(\secref{external-name}). 그
덕분에 plain 포맷을 만드는 데 0.38초 걸리던 것이 0.02초로, 짧은 문서 \.{story.tex}는 0.09초에서
0.01초로, \.{tex.web}을 조판한 536쪽짜리 문서는 0.54초에서 0.27초로 줄었다.
\item{$\bullet$} 워드 |memoryWord|의 변형들을 |unsafe|로 8바이트 하나에 겹쳐 놓는다(\secref{memory-word}).
워드가 48바이트에서 8바이트로 줄어 캐시에 잘 들어맞게 되었다. 같은 본문을 여덟 번 되풀이한
3911쪽짜리 문서가 1.86초에서 1.68초로 줄었고, plain 포맷 파일은 1.56메가바이트에서
284킬로바이트가 되었다.
\item{$\bullet$} 필드 함수들이 배열 |mem|의 인덱스를 |maxHalfword|로 가려, 컴파일러가 경계 검사를 빼게
한다(\secref{mem-array}). 3911쪽짜리 문서가 1.71초에서 1.65초로 줄었다.
\item{$\bullet$} \GO/ 컴파일러의 프로파일 기반 최적화(PGO)를 쓴다. 긴 문서를 조판하며 뜬 프로파일을
\.{default.pgo}로 두면 \.{go build}가 그것을 보고 코드를 다듬는다(\secref{main}의 앞 절). 다시
3\pct!쯤 빨라져 3911쪽짜리 문서가 1.60초에 끝난다.
\item{$\bullet$} 입력 줄을 |ReadSlice|로 한 번에 받고(\secref{input-ln}), \.{DVI} 버퍼를 바이트 배열로 바꾸어
그 구간을 한 번에 쓴다. 둘 다 바이트마다 함수를 부르던 것을 없앤 것이다. 3911쪽짜리 문서가 1.52초에 끝나,
같은 기계에서 \TeX\ Live의 \.{tex}(1.55초)보다 조금 빠르다.
\item{$\bullet$} 쪽을 내보내는 일을 두 고루틴이 나눈다(\secref{dvi-goroutine}). 본체는 박스를 훑으며 \.{DVI} 명령을
적어 채널로 넘기고, 따로 도는 고루틴이 그것을 바이트로 바꾸어 쓰는 동안 다음 쪽을 조판한다. 3911쪽짜리 문서가 1.44초에 끝난다.
처음 바란 대로 고루틴과 채널이 \TeX의 일을 실제로 나누어 맡는 곳이다.
\item{$\bullet$} 로그 파일과 터미널에 문자를 쓸 때 |any|를 거치지 않고(\secref{print-char}), 출력 파일의 버퍼를
64킬로바이트로 늘렸다. 추적을 모두 켜서 로그 파일이 65메가바이트가 되는 536쪽짜리 문서가 0.93초에서 0.75초로 줄었다.
\item{$\bullet$} 열이틀 뒤(2026년 11월 12일)에 프로파일을 다시 떠서 자잘한 것 넷을 더 찾았다. 키워드를 훑을 때 되돌려 둔
토큰을 꺼내지 않고 들여다보기만 한다(\secref{scan-keyword-fast}). 쪽 명령을 쪽마다 넘기지 않고 여러 쪽씩 묶어 넘겨서, 잠든
고루틴을 깨우는 횟수를 줄인다(\secref{ship-mode}의 다음 절). 입력 줄이 버퍼에 넉넉히 들어가면 문자마다 하던 검사를 루프 밖으로
뺀다(\secref{input-ln}). 표 |eqtb|와 배열 |fontInfo|의 필드 함수도 인덱스를 가려 경계 검사를 뺀다(\secref{xeq-level}). 하나하나는
1\pct!나 2\pct!지만 모으면 3911쪽짜리 문서가 1.42초에서 1.35초로 준다. 고루틴을 깨우는 값이 비싼 리눅스 컨테이너 안에서는
1.78초에서 1.61초가 되었다.
\item{$\bullet$} 브랜치를 다시 떼어 낸 날에는 키워드가 맞는 쪽에도 지름길을 냈다(\secref{scan-keyword-match}). 키워드의 글자들이
전개할 것 없이 눈앞에 놓여 있으면 토큰을 하나씩 꺼내지 않고 한 번에 읽는다. 프로파일에서 치수를 읽는 |scanDimen|의 몫이
13\pct!에서 7\pct!쯤으로 줄었고, 3911쪽짜리 문서는 1.36초에서 1.34초가 되었다.
\item{$\bullet$} 돌려받은 작은 노드를 크기마다 따로 둔 목록에 꿰어 두었다가 그대로 다시 내준다(\secref{sized-nodes}).
3911쪽짜리 문서가 1.34초에서 1.25초로 줄었다. 원본의 알고리즘을 바꾼 첫 번째 것이다.
\item{$\bullet$} 토큰을 읽었다가 되돌려 놓는 대신 읽지 않고 들여다본다(\secref{peek}). 또 치수의 첫 토큰을 되돌렸다가 다시 읽던
것을 없앴다. 3911쪽짜리 문서가 1.25초에서 1.21초로 줄었다.

@ 해 보았지만 얻는 것이 없어 버린 것도 적어 둔다. \.{DVI} 파일의 쓰기 버퍼를 키우는 것은 1\pct!쯤으로 재는 오차
안이었고, 가비지 컬렉션을 끄는 것은 아무 차이가 없었다. 로그 파일 쓰기를 고루틴에게 넘기는 것도 차이가 없었다.
버퍼가 크면 시스템 호출이 이미 몇 번 안 되기 때문이다. 가장 뜨거운 |getNext|에서 흔한 경우(줄 한가운데의 글자,
토큰 목록의 보통 토큰)를 맨 앞에서 지역 변수로 빨리 처리해 보았더니 오히려 1\pct!쯤 느려졌다. 컴파일러는
|switch|를 이미 점프 테이블로 만들고 있고, 비용은 전역 변수를 읽는 데보다 토큰마다 갈리는 분기에서 나오는 듯하다.
토큰의 두 필드를 한 번에 읽고 나눗셈을 시프트로 바꾸어 보아도 차이가 없었다. 프로파일을 새로 뜨는 것, 경계 검사를
모조리 끄는 것(가릴 만한 배열을 가리고 나면 1\pct!쯤 남는다), 글꼴마다 하나씩 있는 작은 배열들의 인덱스를 가리는 것,
|backInput|에서 다 읽힌 한 토큰짜리 목록을 그 자리에서 다시 쓰는 것, 쪽마다 터미널을 비우지 않는 것도 재 보았으나 모두 재는
오차 안이었다. 입력 파일의 줄을 따로 도는
고루틴이 미리 읽어 묶음으로 넘기면 2\pct!쯤 빨라졌지만 쓰지 않기로 했다. 원래보다 훨씬 멀리 앞서 읽게 되므로,
지금 읽고 있는 입력 파일을 \.{\\openout}으로 덮어쓰는 문서에서는 결과가 달라질 수 있기 때문이다. 결과가 한
바이트도 달라지지 않는다는 조건에 예외를 두면서까지 얻을 만한 것은 아니었다.

결과가 같다는 것은 \.{tests/regress.sh}만이 아니라 \GO/의 퍼징으로도 확인한다(\.{tests/fuzz}). 무작위로 만든
plain \TeX\ 입력을 원본을 충실히 옮긴 판의 \TeX과 이 판의 \TeX에 함께 넣고, 남긴 파일과 터미널 출력이 바이트까지
같은지 본다.

조건을 푼 날(바로 아래 문단)에는 박스를 훑는 일까지 통째로 고루틴에게 넘겨 보았다. 본체는 다 지은 쪽의 박스를 건네주기만 하고,
|hlistOut|과 |vlistOut|은 고루틴에서 돈다. 다만 \.{\\write}와 \.{\\special}은 본체의 상태가 있어야 하므로 본체가 박스를 미리 한 번
훑어 처리하고, 박스는 고루틴이 다 내보낸 뒤에 본체가 지운다. 결과는 맞았지만 3911쪽짜리 문서가 1.25초에서 1.32초로 오히려
느려졌다. 미리 훑는 데에만 5\pct!가 들었고, 그것을 빼고 재어도 1.25초 그대로였다. 본체가 방금 지은 박스를 다른 코어가 읽고, 한참
뒤에 본체가 식은 그 노드들을 지워 다시 쓰는 값이, 본체가 훑지 않아서 아끼는 값을 다 먹는다. 지금처럼 작은 명령의 줄만 넘기는
편이 캐시에는 훨씬 낫다. 덤으로 배운 것도 있다. 가짜 문자 노드를 두는 자리 |ligTrick|은 |hlistOut|과 |hpack|이 함께 쓰므로, 둘을
서로 다른 고루틴에서 돌리면 안 된다.

브랜치를 다시 떼어 낸 날에 조건도 풀었다. 이제 이 판에서는 결과가 바이트까지 같지 않아도 되고, 알고리즘과 자료구조도 마음대로
바꿀 수 있다. 그 자유를 처음 쓴 것이 노드 할당기다. 메모리를 쓰는 순서가 달라져서 로그 파일의 메모리 통계 셋, 곧 아직 손대지
않은 워드의 수와 포맷에 내보낸 워드의 수와 쓴 워드의 최댓값이 원본을 충실히 옮긴 판과 달라졌다. 토큰을 들여다보는 지름길은 오류
메시지의 문맥을 바꾼다. 되돌린 토큰을 보여 주는 `\.{<to be read again>}' 줄이 빠질 수 있다. 조판 결과와 그 밖의 출력은 여전히
한 바이트도 다르지 않으며, 시험할 때는 통계 셋을 가리고 지름길을 끈 채로 견준다.
@z

@x [1.3] l.180
아래의 \TeX\ 프로그램은 \GO/의 훌륭한 기능을 다 쓰지는 않는다. 웬만한 고급 언어에 다 있는
기능만 쓰려고 애썼으므로, 코드의 대부분을 다른 언어로 기계적으로 옮길 수 있다. 이를테면
메서드와 맵은 아예 쓰지 않았다. 슬라이스와 인터페이스(|any|)도 운영체제와 주고받는 곳과
찍기 프로시저의 인자 같은 몇 군데에서만 쓴다. 따로 도는 고루틴은 사용자가 보내는 인터럽트
신호를 받는 한 곳에만 있다. 자료 구조는 모두 크기가 정해진 배열 몇 개에 들어 있고,
@y
아래의 \TeX\ 프로그램은 \GO/의 기능을 가리지 않고 쓴다. 다만 처음부터 그렇게 짠 것은 아니다.
뼈대는 원본처럼 웬만한 고급 언어에 다 있는 기능으로 짰고, 거기에 \GO/의 기능을 하나씩
덧대었다(\secref{go-native}). 그래서 코드의 대부분은 여전히 그 뼈대의 모습이다. 따로 도는
고루틴은 사용자가 보내는 인터럽트 신호를 받는 곳과 파일 색인을 만드는 곳에 있다. 자료 구조는
모두 크기가 정해진 배열 몇 개에 들어 있고,
@z

@x [1.4] l.222
	"bufio"
@y
	"bufio"
	"bytes"
@z

@x [1.4] l.231
	"strings"
@y
	"runtime"
	"runtime/pprof"
	"strings"
	"sync"
	"unsafe"
@z

@x [2.27] l.648
이 번역은 그 너그러운 쪽을 골랐다(2026년 11월 14일). 처음에는 원본대로 공백을 넣었는데, 그러면 입력 파일의 제어 문자와
@y
이 판은 그 너그러운 쪽을 골랐다(2026년 11월 14일). 처음에는 원본대로 공백을 넣었는데, 그러면 입력 파일의 제어 문자와
@z

@x [2.27] l.652
같은 꼴로 바꾸는 것은 |xchr|와 상관없는 일이어서, 터미널과 로그 파일에 찍히는 것은 달라지지 않는다.
@y
같은 꼴로 바꾸는 것은 |xchr|와 상관없는 일이어서(\secref{print-char} 근처), 터미널과 로그 파일에 찍히는 것은 달라지지 않는다.
@z

@x [3.31] l.750
이진 파일을 입력용으로 열 때는 첫 원소를 미리 읽어 |buf|에 넣어 둔다. 워드 파일의 형
@y
텍스트 파일을 출력용으로 열면 64킬로바이트짜리 쓰기 버퍼를 둔다. 로그 파일처럼 많이 쓰는 파일은 버퍼가 클수록 시스템 호출이 준다. 워드 파일의 형
@z

@x [3.31] l.764
	*f = alphaFile{f: file, w: bufio.NewWriter(file)}
@y
	*f = alphaFile{f: file, w: bufio.NewWriterSize(file, 1<<16)}
@z

@x [3.31] l.766
}

@y
}

@ 이진 파일을 여는 함수들이다. 입력용으로 열 때는 첫 원소를 미리 읽어 |buf|에 넣어 둔다.

@<함수들@>=
@z

@x [3.33] l.808
배포판의 \.{kpsewhich} 명령에게 물어본다. 다만 포맷 파일은 구현마다 형식이 달라 다른 \TeX의
것을 읽을 수 없으므로 \.{kpsewhich}에게 묻지 않는다. 끝내 찾지 못하면 머리말을 뗀 이름을
돌려주므로, 그런 파일이 현재 디렉터리에 있으면 그것이 열린다.

\.{kpsewhich}는 부를 때마다 배포판의 파일 목록을 처음부터 읽으므로 한 번에 0.1초쯤 걸린다.
입력 파일은 몇 개 안 되니 상관없지만, plain 포맷을 만드는 \.{INITEX}는 글꼴을 마흔 개쯤 읽으므로
그것만으로도 4초가 넘게 걸린다. 그래서 글꼴만은 다르게 한다. 처음 글꼴을 찾을 때
\.{kpsewhich}에게서 글꼴 디렉터리의 목록을 한 번만 받아, 그 디렉터리들을 훑으며 이름에서
경로로 가는 표 |tfmFiles|를 만들어 둔다. 목록에 나온 순서대로 훑으면서 먼저 나온 것을 남기므로,
같은 이름이 여럿이면 맨 앞에 있는 현재 디렉터리의 것이 이긴다. 표에 없는 글꼴만
\.{kpsewhich}에게 따로 묻는다.
@y
배포판이 쓰는 방식대로 찾는다. 다만 포맷 파일은 구현마다 형식이 달라 다른 \TeX의 것을 읽을
수 없으므로 배포판에서 찾지 않는다. 끝내 찾지 못하면 머리말을 뗀 이름을 돌려주므로, 그런
파일이 현재 디렉터리에 있으면 그것이 열린다.

배포판에서 파일을 찾는 것은 원래 \.{kpsewhich} 명령이 하는 일이다. 그런데 \.{kpsewhich}는
부를 때마다 배포판의 파일 목록 데이터베이스(\.{ls-R}, 26만 항목)를 처음부터 읽으므로 한 번에
0.1초쯤 걸린다. \.{story.tex} 같은 짧은 문서라면 \TeX이 실제로 조판하는 데 드는 시간의 스무
배다. 그래서 나는 이 일을 \GO/답게 나누어 하기로 했다(2026년 10월 31일). 주 프로그램은
시작하자마자 고루틴 하나를 띄워 파일 색인을 만들게 하고(\secref{texmf-index}), 자기는 그동안
포맷 파일을 읽고 조판을 시작한다. 배포판의 파일을 처음 찾을 때에야 색인이 다 됐는지
기다린다.

색인이 답을 하나로 정하지 못할 때만 \.{kpsewhich}에게 직접 묻는다. 같은 이름이 검색 경로의
한 원소 안에 여럿 있을 때, 그리고 이름을 아예 찾지 못했을 때가 그렇다. \.{kpsewhich}는
여럿 가운데 하나를 고르는 나름의 순서가 있고, 찾지 못하면 대소문자를 가리지 않고 한 번 더
찾아 본다. 이런 판단은 흉내 내기보다 그에게 맡기는 편이 안전하다. 그러면 어떤 이름에 대해서든
\.{kpsewhich}와 똑같은 파일을 고르게 된다.
@z

@x [3.33] l.824
	for _, a := range [...]struct{ area, env string }{
		{"TeXinputs:", "TEXINPUTS"}, {"TeXfonts:", "TEXFONTS"},
		{"TeXformats:", "TEXFORMATS"}} {
@y
	for _, a := range [...]struct{ area, env, kind string }{
		{"TeXinputs:", "TEXINPUTS", "tex"}, {"TeXfonts:", "TEXFONTS", "tfm"},
		{"TeXformats:", "TEXFORMATS", ""}} {
@z

@x [3.33] l.836
			if a.env == "TEXFONTS" {
				@<글꼴 디렉터리들을 훑어 표 |tfmFiles|를 아직 안 만들었으면 만들라@>
				if p, ok := tfmFiles[nm]; ok {
					return p
				}
			}
			if a.env != "TEXFORMATS" {
@y
			if a.kind != "" {
				@<색인에서 |nm|을 찾아 하나로 정해지면 그 경로를 돌려주라@>
@z

@x [3.34] l.855
@ 글꼴 디렉터리의 목록은 \.{kpsewhich -show-path=tfm}이 쌍점으로 나누어 알려 준다. 끝이
`\.{//}'인 디렉터리는 그 아래를 모두 뒤지라는 뜻이다. 앞에 붙은 `\.{!!}'는 디스크를 뒤지지
말고 파일 목록 데이터베이스만 믿으라는 뜻인데, 여기서는 어차피 디스크를 직접 훑으므로 그냥
떼어 낸다. 배포판이 없어서 목록이 비더라도 표는 빈 채로 만들어지므로, 다음에 글꼴을 찾을 때
쓸데없이 다시 훑지 않는다.

@<글꼴 디렉터리들을 훑어...@>=
if tfmFiles == nil {
	tfmFiles = map[string]string{}
	out, _ := exec.Command("kpsewhich", "-show-path=tfm").Output()
	for _, dir := range filepath.SplitList(strings.TrimSpace(string(out))) {
		dir = strings.TrimPrefix(dir, "!!")
		deep := strings.HasSuffix(dir, "//")
		root := strings.TrimRight(dir, "/")
		filepath.WalkDir(root, func(p string, e fs.DirEntry, err error) error {
			switch {
			case err != nil:
			case e.IsDir():
				if p != root && !deep {
					return filepath.SkipDir
				}
			default:
				if _, dup := tfmFiles[e.Name()]; !dup {
					tfmFiles[e.Name()] = p
				}
			}
			return nil
		})
@y
@ \seclabel{texmf-index}배포판이 파일을 찾는 길은 파일 종류마다 정해진 {\it 검색 경로\/}다.
검색 경로는 디렉터리 이름을 쌍점으로 이어 놓은 것이고, \.{kpsewhich -show-path=tfm}처럼 물으면
알려 준다. 경로의 원소 하나하나가 형 |texmfElt|의 값이 된다. 끝이 `\.{//}'인 원소는 그 아래를
모두 뒤지라는 뜻이고, 앞에 `\.{!!}'가 붙은 원소는 디스크를 뒤지지 말고 파일 목록 데이터베이스만
믿으라는 뜻이다. 데이터베이스는 디렉터리 트리의 루트에 놓인 \.{ls-R} 파일로, 그 트리 안의
디렉터리마다 거기 든 파일 이름을 적어 둔 것이다. 원소 가운데 어떤 데이터베이스의 트리 안에
드는 것은 그 데이터베이스를 보고, 그렇지 않은 것은 디스크를 직접 본다.

데이터베이스 하나는 형 |lsR|의 값이다. 파일 이름에서 그 이름을 담은 디렉터리들로 가는 표를
한 장이 아니라 여러 장 둔다. \.{ls-R}을 여러 조각으로 잘라 고루틴들이 동시에 읽고, 조각마다
표를 한 장씩 만들기 때문이다. 표들을 하나로 합치면 그만큼 시간이 더 드니 그대로 둔다. 찾을 때는
표들을 조각의 순서대로 보면 된다.

@<전역 타입@>=
type @!texmfElt struct { // 검색 경로의 원소 하나
	dir    string // 디렉터리
	deep   bool   // 그 아래 디렉터리까지 모두 뒤지는가?
	onlyDB bool   // 데이터베이스만 믿는가?
	db     *lsR   // 이 원소를 덮는 데이터베이스, 없으면 |nil|
	sub    string // 데이터베이스의 루트에서 본 |dir|, `\.{./fonts/tfm}' 꼴
	files  map[string][]string // 디스크를 훑어 얻은 표, 이름에서 경로들로
}
type @!lsR struct { // 파일 목록 데이터베이스 하나
	root  string                // \.{ls-R}이 있는 디렉터리
	parts []map[string][]string // 조각마다 이름에서 디렉터리들로 가는 표
}

@ 색인을 만드는 고루틴은 일을 마치면 채널 |texmfReady|를 닫는다. 닫힌 채널에서 받기는 언제나
곧바로 끝나므로, 파일을 찾는 쪽은 찾을 때마다 이 채널에서 받기만 하면 된다. 처음에는 색인이
다 될 때까지 기다리고, 그 뒤로는 기다리지 않는다. 고루틴이 |texmfPath|에 써 둔 것은 채널을
닫기 전의 일이므로, 받기를 마친 쪽에서는 안전하게 읽을 수 있다.

@<전역 변수@>=
var @!texmfPath map[string][]texmfElt // 파일 종류(\.{tex}, \.{tfm})마다 검색 경로
var @!texmfReady = make(chan struct{}) // 색인이 다 되면 닫힌다

@ 주 프로그램은 시작하자마자 이 고루틴을 띄운다(\secref{main}). 이 고루틴의 일은 둘이다.
검색 경로를 받는 일과, 데이터베이스를 읽는 일이다.

@<파일 색인을 만들 고루틴을 띄우라@>=
go func() {
	defer close(texmfReady)
	@<\.{kpsewhich}에게서 검색 경로를 받아 |texmfPath|를 채우라@>
	@<데이터베이스와 디스크를 동시에 읽어 색인을 채우라@>
}()

@ \.{kpsewhich}에게 검색 경로를 물을 때도 데이터베이스를 다 읽는 0.1초가 든다. 그런데 경로를
알려 주는 데에는 데이터베이스가 필요 없다. 그래서 데이터베이스 목록을 담은 변수
\.{TEXMFDBS}를 없는 곳으로 돌려 놓고 묻는다. 그러면 거의 곧바로 답한다. \.{kpsewhich}는
한 번에 검색 경로 하나만 알려 주므로, 고루틴 둘이 \.{tex}와 \.{tfm}의 경로를 동시에 묻는다.
\.{kpsewhich}가 없으면 경로가 비므로, 그때는 모든 파일을 \.{kpsewhich}에게 직접 묻게
된다(그리고 못 찾는다).

이 고루틴은 데이터베이스가 어디 있는지도 스스로 알아내야 한다. `\.{!!}'가 붙은 원소에서
위로 올라가며 \.{ls-R}이 있는 디렉터리를 찾으면, 그것이 그 원소를 덮는 데이터베이스다.
\TeX\ 배포판의 기본 설정에서는 \.{TEXMFDBS}가 바로 이런 트리들의 목록이다.

@<\.{kpsewhich}에게서 검색 경로를...@>=
kinds, paths := [...]string{"tex", "tfm"}, [2]string{}
var pw sync.WaitGroup
for i, kind := range kinds {
	pw.Go(func() {
		cmd := exec.Command("kpsewhich", "-show-path="+kind)
		cmd.Env = append(os.Environ(), "TEXMFDBS="+os.DevNull)
		out, _ := cmd.Output()
		paths[i] = strings.TrimSpace(string(out))
	})
}
pw.Wait()
texmfPath = map[string][]texmfElt{}
dbs := map[string]*lsR{} // 루트 디렉터리에서 데이터베이스로
for i, kind := range kinds {
	for _, s := range filepath.SplitList(paths[i]) {
		var e texmfElt
		s, e.onlyDB = strings.CutPrefix(s, "!!")
		e.deep = strings.HasSuffix(s, "//")
		if e.dir = strings.TrimRight(s, "/"); e.dir == "" {
			continue
		}
		if e.onlyDB @<|e.dir|에서 위로 올라가며 \.{ls-R}을 찾아 |dbs|에 올리라@>
		texmfPath[kind] = append(texmfPath[kind], e)
@z

@x [3.35] l.886
@ @<전역 변수@>=
var @!tfmFiles map[string]string // 글꼴 파일 이름에서 경로로 가는 표
@y
@ @<|e.dir|에서 위로...@>=
{
	for d := e.dir; d != filepath.Dir(d); d = filepath.Dir(d) {
		if dbs[d] != nil {
			break
		}
		if _, err := os.Stat(filepath.Join(d, "ls-R")); err == nil {
			dbs[d] = &lsR{root: d}
			break
		}
	}
}

@ 이제 원소마다 그것을 덮는 데이터베이스가 있는지 본다. 루트가 원소의 디렉터리이거나 그
조상인 데이터베이스가 덮는다. 데이터베이스마다 그것이 덮는 원소들을 |want|에 모아 두면,
\.{ls-R}을 읽을 때 쓸모없는 디렉터리를 건너뛸 수 있다. 데이터베이스가 덮지 않는 원소 가운데
`\.{//}'로 끝나는 것은 디스크를 훑어서 표를 만든다. 데이터베이스마다, 그리고 훑을 원소마다
고루틴을 하나씩 띄우고, 모두 끝나기를 |wg.Wait|로 기다린다.

@<데이터베이스와 디스크를...@>=
var wg sync.WaitGroup
want := map[*lsR][]texmfElt{}
for _, elts := range texmfPath {
	for i := range elts {
		e := &elts[i]
		for root, db := range dbs {
			if (e.dir == root || strings.HasPrefix(e.dir, root+"/")) &&
				(e.db == nil || len(root) > len(e.db.root)) {
				e.db, e.sub = db, "."+e.dir[len(root):]
			}
		}
		if e.db != nil {
			want[e.db] = append(want[e.db], *e)
		} else if e.deep && !e.onlyDB {
			e.files = map[string][]string{}
			wg.Go(func() { @<디스크에서 |e.dir| 아래를 모두 훑어 |e.files|를 채우라@> })
		}
	}
}
for db, es := range want {
	wg.Go(func() { @<\.{ls-R}을 조각내 고루틴마다 한 조각씩 읽게 하라@> })
}
wg.Wait()

@ @<디스크에서 |e.dir| 아래를...@>=
filepath.WalkDir(e.dir, func(p string, d fs.DirEntry, err error) error {
	if err == nil && !d.IsDir() {
		e.files[d.Name()] = append(e.files[d.Name()], p)
	}
	return nil
})

@ \.{ls-R}은 디렉터리마다 `\.{./tex/plain/base:}'처럼 쌍점으로 끝나는 헤더 줄을 두고, 그
아래에 파일 이름을 한 줄에 하나씩 적는다. 디렉터리와 디렉터리 사이에는 빈 줄이 있다. 그래서
파일을 CPU 수만큼의 비슷한 크기로 자르되, 자르는 곳을 빈 줄 바로 다음의 헤더 줄 앞으로 맞추면
조각마다 따로 읽을 수 있다. 조각의 표는 고루틴을 띄우기 전에 |db.parts|에 차례로 달아 두므로,
고루틴들이 어떤 순서로 끝나든 표의 순서는 파일 안의 순서와 같다.

@<\.{ls-R}을 조각내...@>=
data, err := os.ReadFile(filepath.Join(db.root, "ls-R"))
if err != nil {
	return
}
for k := runtime.NumCPU(); k > 0 && len(data) > 0; k-- {
	cut := len(data)
	if k > 1 {
		if j := bytes.Index(data[cut/k:], []byte("\n\n.")); j >= 0 {
			cut = cut/k + j + 2
		}
	}
	chunk, part := data[:cut], map[string][]string{}
	data = data[cut:]
	db.parts = append(db.parts, part)
	wg.Go(func() { @<조각 |chunk|를 읽어 표 |part|를 채우라@> })
}

@ 조각을 한 줄씩 읽는다. 헤더 줄을 만나면 그 디렉터리가 |es|의 어느 원소에 드는지 보고,
들지 않으면 그 아래의 파일 이름들은 건너뛴다. \.{kpsewhich}처럼 이름이 점으로 시작하는 숨은
디렉터리도 건너뛴다. 절대 경로로 적힌 헤더 줄은 드물지만, 그런 디렉터리도 건너뛰어 두면 거기
든 파일은 \.{kpsewhich}에게 물어서 찾게 된다.

@<조각 |chunk|를...@>=
dir, keep := "", false
for line := range bytes.Lines(chunk) {
	line = bytes.TrimSuffix(line, []byte("\n"))
	switch {
	case len(line) == 0 || line[0] == '%':
	case line[len(line)-1] == ':' && (line[0] == '.' || line[0] == '/'):
		dir, keep = string(line[:len(line)-1]), false
		for _, e := range es {
			if dir == e.sub || e.deep && strings.HasPrefix(dir, e.sub+"/") {
				keep = !strings.Contains(dir, "/.")
				break
			}
		}
	case keep:
		part[string(line)] = append(part[string(line)], dir)
	}
}

@ 찾는 쪽은 색인이 다 되기를 기다렸다가, 검색 경로의 원소를 차례로 본다. 데이터베이스가 덮는
원소는 데이터베이스의 표들에서, 디스크를 훑어 둔 원소는 그 표에서 찾고, 나머지 원소(현재
디렉터리 `\.{.}' 같은 것)는 그 디렉터리에 파일이 있는지 직접 본다. `\.{!!}'가 붙었는데
데이터베이스를 찾지 못한 원소는 건너뛴다. 처음으로 무언가 나온 원소에서
답이 하나뿐이면 그것이 답이다. 여럿이면 고르는 일을 \.{kpsewhich}에게 맡긴다. 데이터베이스가
덮는데 `\.{!!}'가 없는 원소에서 못 찾았을 때도 그렇다. \.{kpsewhich}라면 이어서 디스크를
뒤질 테니까.

@<색인에서 |nm|을...@>=
<-texmfReady
for _, e := range texmfPath[a.kind] {
	var found []string
	switch {
	case e.db != nil:
		for _, part := range e.db.parts {
			for _, d := range part[nm] {
				if d == e.sub || e.deep && strings.HasPrefix(d, e.sub+"/") {
					found = append(found, e.db.root+d[1:]+"/"+nm)
				}
			}
		}
	case e.onlyDB: // 데이터베이스를 못 찾았으니 이 원소에는 아무것도 없다
	case e.deep:
		found = e.files[nm]
	default:
		if _, err := os.Stat(filepath.Join(e.dir, nm)); err == nil {
			found = []string{filepath.Join(e.dir, nm)}
		}
	}
	if len(found) == 1 {
		return found[0]
	}
	if len(found) > 1 || e.db != nil && !e.onlyDB {
		break
	}
}
@z

@x [3.40] l.991
@ 함수 |inputLn|은 지정한 파일의 다음 줄을 버퍼 배열의 빈자리로 가져오고 |true|를 돌려준다.
@y
@ \seclabel{input-ln}함수 |inputLn|은 지정한 파일의 다음 줄을 버퍼 배열의 빈자리로 가져오고 |true|를 돌려준다.
@z

@x [3.40] l.1019
부담을 덜어 주는 것이 현명하다. 다음 코드는 해야 할 일을 보여 주려고 한 번에 한 바이트씩
읽지만, 시스템에 따라 대개는 더 손볼 여지가 있다.
@y
부담을 덜어 주는 것이 현명하다. \GO/에는 바로 그런 루틴이 있다. |bufio.Reader|의 |ReadSlice|는
줄 끝 문자까지를 읽기 버퍼 안의 조각으로 복사 없이 내준다. 그래서 바이트마다 |ReadByte|를 부르던
예전과 달리, 줄마다 한 번만 부르고 그 조각을 훑는다(2026년 10월 31일). 줄이 읽기 버퍼보다 길면
앞부분만 |bufio.ErrBufferFull|과 함께 오므로, 나머지를 이어서 받는다.
@z

@x [3.40] l.1026
	c, err := f.r.ReadByte()
	if err != nil {
@y
	line, err := f.r.ReadSlice('\n')
	if len(line) == 0 {
@z

@x [3.40] l.1031
	for err == nil && c != '\n' @<문자 |c|를 |buffer|에 넣고 다음 문자를 읽으라@>
@y
	for {
		line = bytes.TrimSuffix(line, []byte{'\n'})
		@<조각 |line|을 |buffer|에 넣으라@>
		if err != bufio.ErrBufferFull {
			break
		}
		line, err = f.r.ReadSlice('\n')
	}
@z

@x [3.41] l.1036
@ 앞 절의 안쪽 루프 몸통이다. 문자 하나를 내부 코드로 바꾸어 버퍼에 넣고, 그것이 공백이
@y
@ 조각이 버퍼의 남은 자리에 넉넉히 들어가면 오버플로를 걱정할 일이 없으니, 문자마다 하던 검사를 루프 밖으로 뺀다. 그러면
안쪽 루프에는 내부 코드로 바꾸어 옮겨 적는 일만 남는다. 변수 |maxBufStack|은 다 옮긴 뒤에 한 번만 고치고, 줄 끝의 공백은
뒤에서부터 거슬러 올라가며 찾는다. 문자마다 검사하는 다음 절의 루프와 결과는 같고, 3911쪽짜리 문서의 조판 시간은 1\pct!쯤
준다(2026년 11월 12일). 버퍼가 넘칠지도 모르는 긴 줄만 예전처럼 다음 절의 루프로 한 문자씩 넣는다.
@^inner loop@>

@<조각 |line|을 |buffer|에...@>=
if n := int32(len(line)); last+n < bufSize {
	for i, c := range line {
		buffer[last+int32(i)] = xord[c]
	}
	last += n
	if last > maxBufStack {
		maxBufStack = last
	}
	j := last
	for j > lastNonblank && buffer[j-1] == ' ' {
		j--
	}
	lastNonblank = j
} else {
	for _, c := range line @<문자 |c|를 |buffer|에 넣으라@>
}

@ 느린 길의 안쪽 루프 몸통이다. 문자 하나를 내부 코드로 바꾸어 버퍼에 넣고, 그것이 공백이
@z

@x [3.41] l.1049
	c, err = f.r.ReadByte()
@y
@z

@x [5.70] l.1607
프로그램에서는 그런 절의 값을 먼저 지역 변수(여기서는 |isNl|)에 받아 두고 그 변수를 검사한다.

@y
프로그램에서는 그런 절의 값을 먼저 지역 변수(여기서는 |isNl|)에 받아 두고 그 변수를 검사한다.

문자 하나를 쓸 때는 |wterm|이나 |wlog| 대신 |bufio.Writer|의 |WriteByte|를 바로 부른다. 그 함수들은
인자를 |any|로 받으므로 문자마다 가변 인자 슬라이스를 만들고 형을 가려야 한다. 추적을 켜서 로그 파일이
수십 메가바이트가 되는 문서에서는 이것만으로 조판 시간이 15\pct!쯤 줄었다(2026년 10월 31일).
@^inner loop@>

@z

@x [5.71] l.1628
	wterm(xchr[s])
	wlog(xchr[s])
@y
	termOut.w.WriteByte(xchr[s])
	logFile.w.WriteByte(xchr[s])
@z

@x [5.71] l.1641
	wlog(xchr[s])
@y
	logFile.w.WriteByte(xchr[s])
@z

@x [5.71] l.1647
	wterm(xchr[s])
@y
	termOut.w.WriteByte(xchr[s])
@z

@x [5.71] l.1663
	write(&writeFile[selector], xchr[s])
@y
	writeFile[selector].w.WriteByte(xchr[s])
@z

@x [8.126] l.2846
|x|&.|gr|&(|glueRatio| 하나)\cr
|x.hh.lh|, |x.hh|&.|rh|&(하프워드 필드 둘)\cr
|x.hh.b0|, |x.hh.b1|, |x.hh|&.|rh|&(쿼터워드 필드 둘, 하프워드 필드 하나)\cr
|x.qqqq.b0|, |x.qqqq.b1|, |x.qqqq|&.|b2|, |x.qqqq.b3|\hskip-100pt
  &\qquad\qquad\qquad(쿼터워드 필드 넷)\cr}}$$
@y
|*x|&.|gr()|&(|glueRatio| 하나)\cr
|x.hh().lh|, |x.hh()|&.|rh|&(하프워드 필드 둘)\cr
|x.hh().b0()|, |x.hh().b1()|, |x.hh()|&.|rh|&(쿼터워드 필드 둘, 하프워드 필드 하나)\cr
|x.qqqq().b0()|, |x.qqqq().b1()|, |x.qqqq()|&.|b2()|, |x.qqqq().b3()|\hskip-100pt
  &\qquad\qquad\qquad(쿼터워드 필드 넷)\cr}}$$
괄호가 붙은 것은 필드가 아니라 메서드다. 그 까닭은 \secref{memory-word}에서 설명한다.
@z

@x [8.126] l.2862
주의할 점이 있다. 워드 |memoryWord|의 변형들을 모두 정수 하나의 공간에 겹쳐 꾸려 넣지 않으면 메모리가
낭비된다. 이를테면 |glueRatio|가 정수보다 크면 안 된다. 그런데 \GO/에는 변형들을 한 공간에
겹쳐 놓는 가변 레코드가 없으므로, 여기서는 |memoryWord|를 변형마다 따로 자리를 둔 구조체로
정의한다(\secref{memory-word}). 그래서 워드 하나가 차지하는 메모리가 몇 배로 늘어나지만, 요즘
컴퓨터에서는 견딜 만하다.
@y
주의할 점이 있다. 워드 |memoryWord|의 변형들을 모두 정수 하나의 공간에 겹쳐 꾸려 넣지 않으면
귀한 메모리가 끔찍하게 낭비된다. 이를테면 |glueRatio|가 정수보다 크면 안 된다. \GO/에는 변형들을
한 공간에 겹쳐 놓는 가변 레코드가 없지만, |unsafe| 패키지를 쓰면 흉내 낼 수 있다(\secref{memory-word}).
다만 |glueRatio|를 |float64|로 두었으므로 워드 하나는 정수 둘 크기인 8바이트가 된다.
@z

@x [8.129] l.2943
정수 자료와 |scaled| 자료는 같은 필드 |sc|에 들어간다. \GO/에는 가변 레코드(C의 공용체)가 없으므로
|memoryWord|는 변형을 모두 따로 담는 구조체이고, 하프워드 필드 |lh|와 쿼터워드 필드 |b0|, |b1|도
따로 있다. 그래도 \TeX은 한 워드에 어떤 변형으로 쓴 값을 다른 변형으로 읽는 일이 없으므로, 필드가
겹치든 겹치지 않든 동작은 똑같다. 쿼터워드와 하프워드는 |asciiCode|처럼 |int32|의
별칭이다(\secref{ascii-code}).
@y
\GO/에는 가변 레코드(C의 공용체)가 없다. 그래서 이 번역은 처음에 |memoryWord|를 변형마다 자리를
따로 둔 구조체로 정의했다. 정수 하나와 글루 비율 하나, 하프워드 둘과 쿼터워드 여섯이 저마다 자리를
차지하니 워드 하나가 48바이트나 되었다. 원본이 걱정한 바로 그 낭비다. 지금은 |unsafe| 패키지로
공용체를 흉내 내어 모든 변형을 8바이트 하나에 겹쳐 놓는다. 그래서 큰 배열 |mem|이
1.4메가바이트에서 240킬로바이트로 줄었다(2026년 10월 31일).

자리는 \TeX\ Live와 똑같이 잡았다. 앞의 4바이트는 하프워드 |rh|의 자리다. 뒤의 4바이트는 하프워드
|lh|와 정수 |sc|가 함께 쓰고, 쿼터워드 |b0|, |b1|, |b2|, |b3|은 그 4바이트를 한 바이트씩 나누어
쓴다. 글루 비율만 8바이트를 다 쓴다. 그러니 |sc|나 쿼터워드에 무엇을 쓰든 |rh|, 곧 |link|
필드는 다치지 않는다. \TeX은 필드의 자리를 아무것도 가정하지 않으므로 꼭 이래야 하는 것은
아니지만, 수십 년 동안 쓰인 배치를 따르면 마음이 놓인다. 쿼터워드가 한 바이트이므로
|maxQuarterword|는 255를 넘을 수 없다.

구조체의 진짜 필드는 |sc| 하나뿐이고, 나머지 변형은 메서드로 꺼낸다(다음 절). |x.hh()|, |x.qqqq()|,
|x.gr()|는 워드 |x|를 저마다 |twoHalves|, |fourQuarters|, |glueRatio|로 본 포인터를 돌려준다.
그래서 |mem[p].hh().rh=q|처럼 그 자리에 바로 쓸 수 있다. 쿼터워드는 |q.b0()|처럼 읽고
|q.setB0(v)|처럼 쓴다. 바이트에 담긴 값을 |quarterword|, 곧 |int32|로 넓혀 돌려주므로, 부르는
쪽에서는 쿼터워드가 바이트라는 것을 몰라도 된다.
@z

@x [8.129] l.2956
	@!lh halfword // 이 필드와 다음 두 필드는 겹쳐 놓아도 된다
	@!b0 quarterword
	@!b1 quarterword
}
type @!fourQuarters struct {
	b0 quarterword
	b1 quarterword
	@!b2 quarterword
	@!b3 quarterword
}
type @!memoryWord struct {
	@!sc int32 // 정수나 |scaled| 값
	@!gr glueRatio
	@!hh twoHalves
	@!qqqq fourQuarters
@y
	@!lh halfword // 쿼터워드 |b0|와 |b1|은 이 자리의 첫 두 바이트다
}
type @!fourQuarters [4]uint8 // 쿼터워드 |b0|, |b1|, |b2|, |b3|
type @!memoryWord struct {
	_ [0]uint64 // 워드를 8바이트 경계에 맞추어 |gr|을 읽을 수 있게 한다
	_ halfword // |hh().rh|의 자리
	@!sc int32 // 정수나 |scaled| 값, |hh().lh|와 같은 자리
@z

@x [8.129] l.2977
	atEOF bool        // 파일의 끝에 이르렀는가?
}
@y
	atEOF bool        // 파일의 끝에 이르렀는가?
}

@ 워드의 변형을 꺼내는 메서드들이다. 어떤 포인터를 다른 형의 포인터로 바꾸려면 |unsafe.Pointer|를
거쳐야 한다. 메서드들이 아주 짧아서 컴파일러가 모두 인라인하므로, 결국 메모리를 한 번 읽거나
쓰는 명령 하나가 된다. 하프워드 짝의 쿼터워드 |b0|와 |b1|은 |lh|의 자리를 |fourQuarters|로 보고
그 앞의 두 바이트를 쓴다. 그러니 워드 |x|에서 |x.hh().b0()|와 |x.qqqq().b0()|는 같은 바이트다.

@<정의@>=
func (w *memoryWord) @!hh() *twoHalves { return (*twoHalves)(unsafe.Pointer(w)) }
func (w *memoryWord) @!qqqq() *fourQuarters { return (*fourQuarters)(unsafe.Pointer(&w.sc)) }
func (w *memoryWord) @!gr() *glueRatio { return (*glueRatio)(unsafe.Pointer(w)) }

func (h *twoHalves) quarters() *fourQuarters { return (*fourQuarters)(unsafe.Pointer(&h.lh)) }
func (h *twoHalves) @!b0() quarterword { return h.quarters().b0() }
func (h *twoHalves) @!b1() quarterword { return h.quarters().b1() }
func (h *twoHalves) setB0(v quarterword) { h.quarters().setB0(v) }
func (h *twoHalves) setB1(v quarterword) { h.quarters().setB1(v) }

func (q fourQuarters) b0() quarterword { return quarterword(q[0]) }
func (q fourQuarters) b1() quarterword { return quarterword(q[1]) }
func (q fourQuarters) @!b2() quarterword { return quarterword(q[2]) }
func (q fourQuarters) @!b3() quarterword { return quarterword(q[3]) }
func (q *fourQuarters) setB0(v quarterword) { q[0] = uint8(v) }
func (q *fourQuarters) setB1(v quarterword) { q[1] = uint8(v) }
func (q *fourQuarters) setB2(v quarterword) { q[2] = uint8(v) }
func (q *fourQuarters) setB3(v quarterword) { q[3] = uint8(v) }
@z

@x [8.130] l.2991
	printScaled(round(unity * float(w.gr)))
	printLn()
@^real multiplication@>
	printInt(w.hh.lh)
	printChar('=')
	printInt(w.hh.b0)
	printChar(':')
	printInt(w.hh.b1)
	printChar(';')
	printInt(w.hh.rh)
	printChar(' ')
	printInt(w.qqqq.b0)
	printChar(':')
	printInt(w.qqqq.b1)
	printChar(':')
	printInt(w.qqqq.b2)
	printChar(':')
	printInt(w.qqqq.b3)
@y
	printScaled(round(unity * float(*w.gr())))
	printLn()
@^real multiplication@>
	printInt(w.hh().lh)
	printChar('=')
	printInt(w.hh().b0())
	printChar(':')
	printInt(w.hh().b1())
	printChar(';')
	printInt(w.hh().rh)
	printChar(' ')
	printInt(w.qqqq().b0())
	printChar(':')
	printInt(w.qqqq().b1())
	printChar(':')
	printInt(w.qqqq().b2())
	printChar(':')
	printInt(w.qqqq().b3())
@z

@x [9.132] l.3028
@ 배열 |mem|은 따로 할당하는 두 영역으로 나뉘지만, 두 영역 사이의 경계는 고정되어 있지 않다. 두
@y
@ \seclabel{mem-array}배열 |mem|은 따로 할당하는 두 영역으로 나뉘지만, 두 영역 사이의 경계는 고정되어 있지 않다. 두
@z

@x [9.132] l.3081
여기서는 0부터 |memMax|까지 잡는다. 위의 부등식에서 |null<=memMin|이고 |null=minHalfword=0|이므로,
이렇게 해도 인덱스를 그대로 쓸 수 있다. 인덱스가 |memMin|보다 작은 워드는 쓰지 않는다.
@y
여기서는 0부터 세고, 위의 부등식에서 |null<=memMin|이고 |null=minHalfword=0|이므로 인덱스를 그대로
쓸 수 있다. 인덱스가 |memMin|보다 작은 워드는 쓰지 않는다.

그런데 배열의 크기는 |memMax+1|이 아니라 |maxHalfword+1|, 곧 $2^{23}$이다. \GO/는 배열을 읽을
때마다 인덱스가 범위 안에 있는지 검사하는데, |link|나 |width| 같은 필드 함수는 \TeX의 안쪽 루프에서
쉴 새 없이 불리므로 이 검사도 무시하지 못할 만큼 쌓인다. 크기가 2의 거듭제곱인 배열의 인덱스를
`|p&maxHalfword|'처럼 그 크기에서 1을 뺀 값으로 가리면, 컴파일러는 인덱스가 범위를 벗어날 수 없음을
알고 검사를 빼 버린다. 포인터는 하프워드이므로 |maxHalfword|를 넘지 않으니, 이렇게 가려도 인덱스는
조금도 바뀌지 않는다. 필드 함수들만 이렇게 고쳤는데도 긴 문서의 조판 시간이 4\pct!쯤 줄었다
(2026년 10월 31일). 늘어난 배열의 뒷부분은 손대지 않으므로 운영체제가 실제 메모리를 내주지도
않는다.
@z

@x [9.132] l.3086
맞추어 65535에서 $2^{23}-1$로 올렸다(2026년 11월 14일). 운영체제는 배열에서 실제로 손댄 부분에만 메모리를 내주므로, 작은
문서를 조판할 때 드는 메모리는 그대로다.

@<전역 변수@>=
var @!mem [memMax + 1]memoryWord // 큰 동적 저장 영역
@y
맞추어 65535에서 $2^{23}-1$로 올렸다(2026년 11월 14일). 워드 하나가 8바이트이니 배열 |mem|은 64메가바이트가 된다.
@^inner loop@>

@<전역 변수@>=
var @!mem [maxHalfword + 1]memoryWord // 큰 동적 저장 영역
@z

@x [9.134] l.3111
함수 |link(p)|와 |info(p)|는 |mem[p].hh.rh|와 |mem[p].hh.lh|를 읽는다. 이 필드들을 바꿀 때는
@y
함수 |link(p)|와 |info(p)|는 |mem[p].hh().rh|와 |mem[p].hh().lh|를 읽는다. 이 필드들을 바꿀 때는
@z

@x [9.134] l.3116
func link(p pointer) halfword       { return mem[p].hh.rh } // 메모리 워드의 |link| 필드
func setLink(p pointer, v halfword) { mem[p].hh.rh = v }
func info(p pointer) halfword       { return mem[p].hh.lh } // 메모리 워드의 |info| 필드
func setInfo(p pointer, v halfword) { mem[p].hh.lh = v }
@y
func link(p pointer) halfword       { return mem[p&maxHalfword].hh().rh } // 메모리 워드의 |link| 필드
func setLink(p pointer, v halfword) { mem[p&maxHalfword].hh().rh = v }
func info(p pointer) halfword       { return mem[p&maxHalfword].hh().lh } // 메모리 워드의 |info| 필드
func setInfo(p pointer, v halfword) { mem[p&maxHalfword].hh().lh = v }
@z

@x [9.143] l.3313
	var t int32 // 임시 레지스터
@y
	var t int32 // 임시 레지스터
	@<크기가 |s|인 노드가 크기별 목록에 있으면 그것을 돌려주라@>
@z

@x [9.143] l.3323
	}
@y
	}
	@<크기별 목록에 노드가 있으면 모두 원형 리스트로 돌려보내고 |goto restart|@>
@z

@x [9.148] l.3424
	setNodeSize(p, s)
	setLink(p, emptyFlag)
	q := llink(rover) // |llink(rover)|
	setLlink(p, q)
	setRlink(p, rover) // 두 연결을 다 놓는다
	setLlink(rover, p)
	setRlink(q, p) // |p|를 루프에 끼워 넣는다
	if stat {
		varUsed -= s // 통계를 유지한다
@y
	if stat {
		varUsed -= s // 통계를 유지한다
	}
	if s < sizedNodes {
		setLink(p, sizeFree[s]); sizeFree[s] = p
		return
	}
	@<노드 |p|를 크기가 |s|인 빈 노드로 만들어 |rover| 바로 앞에 끼워 넣으라@>
}

@ @<노드 |p|를 크기가 |s|인 빈 노드로...@>=
setNodeSize(p, s)
setLink(p, emptyFlag)
q := llink(rover) // |llink(rover)|
setLlink(p, q)
setRlink(p, rover) // 두 연결을 다 놓는다
setLlink(rover, p)
setRlink(q, p) // |p|를 루프에 끼워 넣는다

@ \seclabel{sized-nodes}여기까지가 원본의 할당기다. 이 판에서는 그 앞에 지름길을 하나 놓았다(2026년 11월 14일). \TeX이
얻고 돌려주는 노드는 거의 다 몇 가지 작은 크기다. 글루와 커닝과 페널티는 두 워드, 글루 명세는 네 워드, 박스는 일곱 워드다.
그리고 쪽 하나를 내보낼 때마다 그 노드들이 한꺼번에 풀렸다가 다음 쪽을 만드는 동안 같은 크기로 다시 나간다. 그러니 돌려받은
작은 노드를 원형 리스트에 넣어 이웃과 합쳤다가 도로 쪼개는 것은 헛일이다. 그래서 크기가 |sizedNodes|보다 작은 노드는 크기마다
따로 둔 목록 |sizeFree[s]|의 맨 앞에 꿰어 두었다가, 같은 크기를 달라고 하면 원형 리스트를 돌지 않고 거기서 바로 내준다.
한 워드짜리 노드의 목록 |avail|과 같은 방식이다. 목록에 든 노드는 |link|로 이어지므로 첫 워드가 |emptyFlag|가 아니다. 그래서
원형 리스트의 할당기는 그런 노드를 쓰고 있는 노드로 여겨 건드리지 않는다.

이렇게 묶어 둔 워드들은 다른 크기의 요청에는 쓸 수 없다. 그래서 원형 리스트를 한 바퀴 다 돌고도 자리를 찾지 못하면, 메모리를
늘리거나 넘쳤다고 알리기 전에 목록의 노드를 모두 원형 리스트로 돌려보내고 처음부터 다시 찾는다. 그러면 원본이 넘치지 않을 곳에서
이 판이 넘치는 일은 없다. \.{INITEX}가 메모리를 내보내기 전에 부르는 |getNode|$(2^{30})$도 이 길을 지나므로, 포맷
파일에는 원형 리스트만 남는다.

이 지름길로 3911쪽짜리 문서의 조판 시간이 6\pct!쯤 줄었다. 그 대신 메모리를 쓰는 순서가 원본과 달라져서, 로그 파일의 메모리
통계 가운데 아직 손대지 않은 워드의 수 같은 것은 원본과 달라질 수 있다. 쓰고 있는 워드의 수 |varUsed|는 그대로다.
@^inner loop@>

@<전역 변수@>=
const @!sizedNodes = 16 // 이보다 작은 노드는 크기별 목록으로 관리한다
var @!sizeFree [sizedNodes]pointer // 크기마다 따로 둔 빈 노드의 목록

@ @<크기가 |s|인 노드가 크기별 목록에...@>=
if s < sizedNodes {
	if p = sizeFree[s]; p != null {
		sizeFree[s] = link(p); setLink(p, null)
		if stat {
			varUsed += s // 사용 통계를 유지한다
		}
		return p
	}
}

@ 블록으로 싸 둔 것은 그 안에서 선언하는 변수들 때문이다. \GO/는 변수 선언을 건너뛰어 앞으로 가는 |goto|를 허락하지
않는데, 이 자리 위에는 레이블 |found|로 가는 |goto|가 있다.

@<크기별 목록에 노드가 있으면...@>=
{
	released := false // 돌려보낸 노드가 있는가?
	for s := int32(2); s < sizedNodes; s++ {
		for sizeFree[s] != null {
			p := sizeFree[s]
			sizeFree[s] = link(p)
			@<노드 |p|를 크기가 |s|인 빈 노드로...@>
			released = true
		}
	}
	if released {
		goto restart
@z

@x [10.151] l.3494
func typ(p pointer) quarterword       { return mem[p].hh.b0 } // 이것이 어떤 종류의 노드인지 밝힌다
func setType(p pointer, v quarterword) { mem[p].hh.b0 = v }
func subtype(p pointer) quarterword     { return mem[p].hh.b1 } // 어떤 경우의 두 번째 식별
func setSubtype(p pointer, v quarterword) { mem[p].hh.b1 = v }
@y
func typ(p pointer) quarterword       { return mem[p&maxHalfword].hh().b0() } // 이것이 어떤 종류의 노드인지 밝힌다
func setType(p pointer, v quarterword) { mem[p&maxHalfword].hh().setB0(v) }
func subtype(p pointer) quarterword     { return mem[p&maxHalfword].hh().b1() } // 어떤 경우의 두 번째 식별
func setSubtype(p pointer, v quarterword) { mem[p&maxHalfword].hh().setB1(v) }
@z

@x [10.153] l.3594
func width(p pointer) scaled              { return mem[p+widthOffset].sc } // 박스의 너비, sp 단위
func setWidth(p pointer, v scaled)       { mem[p+widthOffset].sc = v }
func depth(p pointer) scaled              { return mem[p+depthOffset].sc } // 박스의 깊이, sp 단위
func setDepth(p pointer, v scaled)       { mem[p+depthOffset].sc = v }
func height(p pointer) scaled             { return mem[p+heightOffset].sc } // 박스의 높이, sp 단위
func setHeight(p pointer, v scaled)      { mem[p+heightOffset].sc = v }
func shiftAmount(p pointer) scaled       { return mem[p+4].sc } // 자리 옮김 거리, sp 단위
func setShiftAmount(p pointer, v scaled) { mem[p+4].sc = v }
@y
@ 박스 노드의 필드를 읽고 쓰는 함수들이다. 다른 필드 함수들처럼 인덱스를 |maxHalfword|로 가려
경계 검사를 피한다(\secref{mem-array}).

@<정의@>=
func width(p pointer) scaled              { return mem[(p+widthOffset)&maxHalfword].sc } // 박스의 너비, sp 단위
func setWidth(p pointer, v scaled)       { mem[(p+widthOffset)&maxHalfword].sc = v }
func depth(p pointer) scaled              { return mem[(p+depthOffset)&maxHalfword].sc } // 박스의 깊이, sp 단위
func setDepth(p pointer, v scaled)       { mem[(p+depthOffset)&maxHalfword].sc = v }
func height(p pointer) scaled             { return mem[(p+heightOffset)&maxHalfword].sc } // 박스의 높이, sp 단위
func setHeight(p pointer, v scaled)      { mem[(p+heightOffset)&maxHalfword].sc = v }
func shiftAmount(p pointer) scaled       { return mem[(p+4)&maxHalfword].sc } // 자리 옮김 거리, sp 단위
func setShiftAmount(p pointer, v scaled) { mem[(p+4)&maxHalfword].sc = v }
@z

@x [10.153] l.3608
func glueSet(p pointer) glueRatio       { return mem[p+glueOffset].gr } // 글루 설정을 위한 형 |glueRatio|의 워드
func setGlueSet(p pointer, v glueRatio) { mem[p+glueOffset].gr = v }
@y
func glueSet(p pointer) glueRatio       { return *mem[(p+glueOffset)&maxHalfword].gr() } // 글루 설정을 위한 형 |glueRatio|의 워드
func setGlueSet(p pointer, v glueRatio) { *mem[(p+glueOffset)&maxHalfword].gr() = v }
@z

@x [10.158] l.3681
func floatCost(p pointer) int32           { return mem[p+1].sc } // 쓰일 |floatingPenalty|
func setFloatCost(p pointer, v int32)    { mem[p+1].sc = v }
@y
func floatCost(p pointer) int32           { return mem[(p+1)&maxHalfword].sc } // 쓰일 |floatingPenalty|
func setFloatCost(p pointer, v int32)    { mem[(p+1)&maxHalfword].sc = v }
@z

@x [10.159] l.3699
func markPtr(p pointer) int32        { return mem[p+1].sc } // 표시의 토큰 목록의 헤드
func setMarkPtr(p pointer, v int32) { mem[p+1].sc = v }
@y
func markPtr(p pointer) int32        { return mem[(p+1)&maxHalfword].sc } // 표시의 토큰 목록의 헤드
func setMarkPtr(p pointer, v int32) { mem[(p+1)&maxHalfword].sc = v }
@z

@x [10.170] l.3888
func stretch(p pointer) scaled                  { return mem[p+2].sc } // 이 글루 덩어리의 늘어남
func setStretch(p pointer, v scaled)           { mem[p+2].sc = v }
func shrink(p pointer) scaled                   { return mem[p+3].sc } // 이 글루 덩어리의 줄어듦
func setShrink(p pointer, v scaled)            { mem[p+3].sc = v }
@y
func stretch(p pointer) scaled                  { return mem[(p+2)&maxHalfword].sc } // 이 글루 덩어리의 늘어남
func setStretch(p pointer, v scaled)           { mem[(p+2)&maxHalfword].sc = v }
func shrink(p pointer) scaled                   { return mem[(p+3)&maxHalfword].sc } // 이 글루 덩어리의 줄어듦
func setShrink(p pointer, v scaled)            { mem[(p+3)&maxHalfword].sc = v }
@z

@x [10.177] l.3998
func penalty(p pointer) int32        { return mem[p+1].sc } // 여기서 목록을 나누는 데 드는 추가 비용
func setPenalty(p pointer, v int32) { mem[p+1].sc = v }
@y
func penalty(p pointer) int32        { return mem[(p+1)&maxHalfword].sc } // 여기서 목록을 나누는 데 드는 추가 비용
func setPenalty(p pointer, v int32) { mem[(p+1)&maxHalfword].sc = v }
@z

@x [10.179] l.4028
func glueStretch(p pointer) scaled              { return mem[p+glueOffset].sc } // 미정 노드의 늘어남 합계
func setGlueStretch(p pointer, v scaled)       { mem[p+glueOffset].sc = v }
@y
func glueStretch(p pointer) scaled              { return mem[(p+glueOffset)&maxHalfword].sc } // 미정 노드의 늘어남 합계
func setGlueStretch(p pointer, v scaled)       { mem[(p+glueOffset)&maxHalfword].sc = v }
@z

@x [12.202] l.4529
|p|가 망가진 포인터이거나 아무렇게나 고른 값이라면, |mem[p]|에는 눈금 정수가 들어 있는데 |mem[p].hh|를
@y
|p|가 망가진 포인터이거나 아무렇게나 고른 값이라면, |mem[p]|에는 눈금 정수가 들어 있는데 |mem[p].hh()|를
@z

@x [16.237] l.5347
쓰는 함수의 짝으로 만든다. 저마다 |aux.sc|, |aux.hh.lh|, |aux.hh.rh|, |aux.sc|를 가리킨다.
@y
쓰는 함수의 짝으로 만든다. 저마다 |aux.sc|, |aux.hh().lh|, |aux.hh().rh|, |aux.sc|를 가리킨다.
@z

@x [16.237] l.5359
func spaceFactor() halfword            { return aux.hh.lh } // 가로 모드에서 |aux|의 한 부분
func setSpaceFactor(v halfword)       { aux.hh.lh = v }
func clang() halfword                   { return aux.hh.rh } // 가로 모드에서 |aux|의 다른 부분
func setClang(v halfword)              { aux.hh.rh = v }
@y
func spaceFactor() halfword            { return aux.hh().lh } // 가로 모드에서 |aux|의 한 부분
func setSpaceFactor(v halfword)       { aux.hh().lh = v }
func clang() halfword                   { return aux.hh().rh } // 가로 모드에서 |aux|의 다른 부분
func setClang(v halfword)              { aux.hh().rh = v }
@z

@x [16.243] l.5510
	printInt(a.hh.lh)
	if m > 0 {
		if a.hh.rh > 0 {
			printStr(", current language ")
			printInt(a.hh.rh)
@y
	printInt(a.hh().lh)
	if m > 0 {
		if a.hh().rh > 0 {
			printStr(", current language ")
			printInt(a.hh().rh)
@z

@x [17.245] l.5638
func eqLevelField(w memoryWord) quarterword { return w.hh.b1 }
func eqTypeField(w memoryWord) quarterword  { return w.hh.b0 }
func equivField(w memoryWord) halfword       { return w.hh.rh }

func eqLevel(p pointer) quarterword        { return eqLevelField(eqtb[p]) } // 정의의 수준
func setEqLevel(p pointer, v quarterword) { eqtb[p].hh.b1 = v }
func eqType(p pointer) quarterword         { return eqTypeField(eqtb[p]) } // 등가물의 명령 코드
func setEqType(p pointer, v quarterword)  { eqtb[p].hh.b0 = v }
func equiv(p pointer) halfword              { return equivField(eqtb[p]) } // 등가 값
func setEquiv(p pointer, v halfword)       { eqtb[p].hh.rh = v }
@y
func eqLevelField(w memoryWord) quarterword { return w.hh().b1() }
func eqTypeField(w memoryWord) quarterword  { return w.hh().b0() }
func equivField(w memoryWord) halfword       { return w.hh().rh }

func eqLevel(p pointer) quarterword        { return eqLevelField(eqtb[p&eqtbMask]) } // 정의의 수준
func setEqLevel(p pointer, v quarterword) { eqtb[p&eqtbMask].hh().setB1(v) }
func eqType(p pointer) quarterword         { return eqTypeField(eqtb[p&eqtbMask]) } // 등가물의 명령 코드
func setEqType(p pointer, v quarterword)  { eqtb[p&eqtbMask].hh().setB0(v) }
func equiv(p pointer) halfword              { return equivField(eqtb[p&eqtbMask]) } // 등가 값
func setEquiv(p pointer, v halfword)       { eqtb[p&eqtbMask].hh().rh = v }
@z

@x [17.269] l.6239
func count(n int32) int32             { return eqtb[countBase+n].sc }
func intPar(n int32) int32           { return eqtb[intBase+n].sc } // 정수 매개변수
@y
func count(n int32) int32             { return eqtb[(countBase+n)&eqtbMask].sc }
func intPar(n int32) int32           { return eqtb[(intBase+n)&eqtbMask].sc } // 정수 매개변수
@z

@x [17.284] l.6636
func dimen(n int32) scaled         { return eqtb[scaledBase+n].sc }
func dimenPar(n int32) scaled     { return eqtb[dimenBase+n].sc } // 눈금 양
@y
func dimen(n int32) scaled         { return eqtb[(scaledBase+n)&eqtbMask].sc }
func dimenPar(n int32) scaled     { return eqtb[(dimenBase+n)&eqtbMask].sc } // 눈금 양
@z

@x [17.291] l.6787
@<전역 변수@>=
var @!eqtb [eqtbSize + 1]memoryWord
@y
표 |eqtb|의 크기도 |eqtbSize+1|이 아니라 그보다 큰 2의 거듭제곱 |eqtbMask+1|로 잡는다. 까닭은 배열
|mem|에서와 같다(\secref{mem-array}). 토큰 하나를 읽을 때마다 불리는 |eqType|과 |equiv|, 매개변수를 읽는 |intPar|와
|dimenPar| 같은 필드 함수들이 인덱스를 |eqtbMask|로 가리면 컴파일러가 경계 검사를 뺀다. 인덱스는 본디
|eqtbSize|를 넘지 않으니 가려도 달라지지 않는다. 표가 정말 그 안에 들어가는지는 음수가 될 수 없는 상수
하나를 선언해서 컴파일러에게 확인시킨다. 글꼴 정보를 담는 배열 |fontInfo|의 필드 함수들도 같은 식으로
고쳤더니 긴 문서의 조판 시간이 1\pct!쯤 줄었다(2026년 11월 12일).
@^inner loop@>

@<전역 변수@>=
const @!eqtbMask = 8191 // |eqtbSize| 이상인 가장 작은 $2^k-1$
const _ = uint(eqtbMask - eqtbSize) // 표가 넘치면 여기서 컴파일이 멈춘다
var @!eqtb [eqtbMask + 1]memoryWord
@z

@x [19.308] l.7256
@<정의@>=
func saveType(p int32) quarterword        { return saveStack[p].hh.b0 } // |saveStack| 항목을 분류한다
func setSaveType(p int32, v quarterword) { saveStack[p].hh.b0 = v }
func saveLevel(p int32) quarterword       { return saveStack[p].hh.b1 } // 영역 5와 6을 위해 저장한 수준, 또는 그룹 코드
func setSaveLevel(p int32, v quarterword) { saveStack[p].hh.b1 = v }
func saveIndex(p int32) halfword          { return saveStack[p].hh.rh } // |eqtb| 위치나 토큰이나 |saveStack| 위치
func setSaveIndex(p int32, v halfword)   { saveStack[p].hh.rh = v }
@y
@ 저장 스택 항목의 세 필드는 하프워드 짝의 필드 |b0|, |b1|, |rh|에 담긴다. 항목의 종류 |saveType|이
가질 수 있는 값도 여기서 정한다.

@<정의@>=
func saveType(p int32) quarterword        { return saveStack[p].hh().b0() } // |saveStack| 항목을 분류한다
func setSaveType(p int32, v quarterword) { saveStack[p].hh().setB0(v) }
func saveLevel(p int32) quarterword       { return saveStack[p].hh().b1() } // 영역 5와 6을 위해 저장한 수준, 또는 그룹 코드
func setSaveLevel(p int32, v quarterword) { saveStack[p].hh().setB1(v) }
func saveIndex(p int32) halfword          { return saveStack[p].hh().rh } // |eqtb| 위치나 토큰이나 |saveStack| 위치
func setSaveIndex(p int32, v halfword)   { saveStack[p].hh().rh = v }
@z

@x [26.453] l.10288
	setLink(p, null)
@y
	setLink(p, null)
	@<되돌려 둔 토큰이 키워드의 첫 글자와 어긋나면 바로 |false|를 돌려주라@>
	@<키워드가 통째로 눈앞에 있으면 한 번에 읽고 |true|를 돌려주라@>
@z

@x [26.453] l.10306
	return true
@y
	return true
}

@ \seclabel{scan-keyword-fast}키워드는 대개 줄줄이 묻는다. 치수 하나를 읽을 때만 해도 |scanDimen|은 `\.{em}'인가, `\.{ex}'인가,
`\.{true}'인가, `\.{pt}'인가 하고 차례로 묻고, 글루라면 `\.{plus}'와 `\.{minus}'가 뒤따른다. 대부분은 첫 글자에서
어긋난다. 그때마다 위의 루틴은 다음 토큰을 |getXToken|으로 꺼내고, 어긋난 것을 보고는 |backInput|으로 도로 밀어 넣는다.
헛수고다. 그래서 다음 토큰이 전개할 것 없는 토큰임을 읽지 않고 알 수 있으면(\secref{peek}) 들여다보기만 하고, 키워드의 첫
글자와 어긋나면 곧장 |false|를 돌려준다.

처음에는(2026년 11월 12일) 출력이 원본과 한 바이트도 달라지지 않도록, 입력 스택의 맨 위가 `되돌린 토큰 하나짜리 목록'일 때만
이렇게 했다. 그때는 느린 길이 끝났을 때와 입력 스택의 모양까지 같다. 지금은 토큰 목록 어디에 있는 토큰이든 들여다본다.
@^inner loop@>

@<되돌려 둔 토큰이 키워드의 첫 글자와...@>=
if peekUnexpandable() &&
	(curCs != 0 || curChr != asciiCode(s[0]) && curChr != asciiCode(s[0])-'a'+'A') {
	return false
}

@ \seclabel{peek}\TeX은 토큰을 하나 읽어 보고 바라던 것이 아니면 되돌려 놓는 일을 아주 자주 한다. 수 뒤에 공백이 있는지,
숫자가 더 이어지는지, 단위 자리에 내부 치수가 오는지를 모두 그렇게 알아본다. 되돌린 토큰은 입력 스택에 새 층을 하나 쌓아
거기에 두므로, 읽고 되돌리는 데에는 노드 하나와 스택의 한 층을 얻었다 내놓는 값이 든다. 3911쪽짜리 문서에서 이 값이 조판
시간의 몇 퍼센트였다.

함수 |peekUnexpandable|은 그 일을 읽지 않고 한다(2026년 11월 14일). 지금 읽는 토큰 목록의 다음 토큰이 전개할 것 없고 공백도
아닌 토큰이면, |getXToken|이 놓았을 값들을 |curCs|, |curCmd|, |curChr|, |curTok|에 놓고 |true|를 돌려준다. 입력은 건드리지
않는다. 그러니 부르는 쪽은 `읽었다가 되돌린' 것으로 치고 넘어가면 된다. 그 밖의 경우에는 |false|를 돌려주고, 부르는 쪽은
원래대로 읽는다. 문자 토큰은 중괄호, 수식 전환, 위아래 첨자, 글자, 기타 문자만 받는다. 정렬의 |tabMark|와 |carRet|은
$v_j$ 틀을 끼워 넣을 수 있고 매개변수 토큰은 인자로 바뀌어야 하기 때문이다. 제어 시퀀스는 뜻이 |maxCommand| 이하인 것,
곧 전개되지 않는 것만 받는다. 줄에서 읽는 중이면 늘 |false|다. 줄의 문자는 아직 토큰이 아니어서, 되돌려 둔 토큰과 달리
그사이에 범주 코드가 바뀌면 다른 토큰이 될 수 있다.

조판 결과는 달라지지 않는다. 달라지는 것은 오류 메시지의 문맥뿐이다. 원본에서는 되돌린 토큰이 따로 한 층을 차지하므로 그
뒤에 오류가 나면 문맥에 `\.{<to be read again>}' 줄이 나오는데, 여기서는 그 토큰이 제자리에 그대로 있으므로 그 줄이 없다.
원본과 문맥까지 같은지 시험할 때는 환경 변수 \.{TEXPEEK}를 `\.{off}'로 주어 이 지름길을 끈다. \.{TRIP} 시험이 그렇게 한다.
@^inner loop@>

@<전역 변수@>=
var @!peekOK = os.Getenv("TEXPEEK") != "off" // 읽지 않고 들여다보아도 되는가?

@ @<함수들@>=
func peekUnexpandable() bool {
	if state != tokenList || loc == null || interrupt != 0 || !peekOK {
		return false
	}
	t := info(loc)
	if t >= csTokenFlag {
		cmd := eqType(t - csTokenFlag)
		if cmd > maxCommand || cmd == spacer || cmd == endv || cmd >= tabMark && cmd <= carRet {
			return false
		}
		curCs = t - csTokenFlag; curCmd = cmd; curChr = equiv(curCs)
	} else {
		cmd := t / 0o400
		if cmd != letter && cmd != otherChar && cmd > mathShift && cmd != supMark && cmd != subMark {
			return false
		}
		curCs = 0; curCmd = cmd; curChr = t % 0o400
	}
	curTok = t
	return true
}

@ \seclabel{scan-keyword-match}맞는 쪽에도 지름길을 낸다(2026년 11월 14일). 키워드가 맞을 때 위의 루틴은 글자마다 |getXToken|을 부르고,
읽은 토큰을 되돌림 목록에 하나씩 적어 두었다가 끝에 가서 그 목록을 버린다. 그런데 `\.{\\kern.5em}'의 `\.{em}'이나
`\.{\\vrule width}'의 `\.{width}'처럼 키워드의 글자들이 전개할 것 없이 눈앞에 그대로 놓여 있을 때가 대부분이다. 그럴 때는
입력을 건드리지 않고 먼저 견주어 보고, 끝까지 맞으면 읽는 자리만 그만큼 옮긴다.

글자들이 놓일 수 있는 곳은 둘이다. 하나는 지금 읽는 토큰 목록이고, 다른 하나는 지금 읽는 줄이다. 줄의 문자는 범주 코드가
|letter|나 |otherChar|일 때만 견준다. 그런 문자는 |getNext|가 어느 상태에서든 그대로 토큰 하나로 만들고 상태를 |midLine|으로
바꾸기 때문이다. 흔한 경우가 하나 더 있다. 함수 |scanDimen|은 단위를 묻기 전에 토큰 하나를 읽었다가 되돌려 두므로, 키워드의 첫
글자는 되돌린 토큰 목록에 있고 나머지는 그 아래층에 있다. 그래서 맨 위가 되돌린 목록이고 그것을 끝까지 읽어도 키워드가
남으면 바로 아래층에서 이어 견준다. 다 맞으면 |getNext|가 했을 그대로 |endTokenList|로 맨 위층을 걷어 낸다. 아래층이
다 읽힌 토큰 목록이면 |getNext|가 그 층도 걷었을 테니 그런 경우는 느린 길에 맡긴다. 어긋나거나, 글자가 모자라거나,
|interrupt|가 0이 아닐 때도 아무것도 건드리지 않고 느린 길로 간다. 그러니 이 지름길이 하는 일은 느린 길이 끝났을 때의
상태를 곧바로 만드는 것뿐이다.

견주는 일은 두 층에서 하므로 함수 둘로 둔다. 둘 다 키워드 |s|의 |k|째 글자부터 견주어, 맞은 데까지의 |k|와 그때의 자리를
돌려준다. 맞은 마지막 토큰은 전역 변수 |curTok|에 남긴다.
@^inner loop@>

@<함수들@>=
func keywordInList(s string, k int, r pointer) (int, pointer) {
	for r != null && k < len(s) {
		t := info(r)
		c := t % 0o400
		if t/0o400 != letter && t/0o400 != otherChar ||
			c != asciiCode(s[k]) && c != asciiCode(s[k])-'a'+'A' {
			break
		}
		curTok = t; k++; r = link(r)
	}
	return k, r
}

func keywordInLine(s string, k int, j, l halfword) (int, halfword) {
	for j <= l && k < len(s) {
		c := buffer[j]
		cat := catCode(c)
		if cat != letter && cat != otherChar ||
			c != asciiCode(s[k]) && c != asciiCode(s[k])-'a'+'A' {
			break
		}
		curTok = cat*0o400 + c; k++; j++
	}
	return k, j
}

@ 변수 |r|과 |j|는 맞은 글자들 바로 다음 자리다. 앞의 것은 토큰 목록 안의 자리이고 뒤의 것은 줄 안의 자리다. 견주는
동안 |curTok|이 바뀌지만, 느린 길로 가더라도 |getXToken|이 곧 다시 놓으므로 탈이 없다.

@<키워드가 통째로 눈앞에...@>=
if interrupt == 0 {
	var r pointer // 토큰 목록에서 맞은 글자들의 다음 자리
	var j halfword // 줄에서 맞은 글자들의 다음 자리
	if state != tokenList {
		k, j = keywordInLine(s, 0, loc, limit)
		if k == len(s) {
			loc = j; state = midLine
			@<마지막으로 맞은 토큰 |curTok|을 방금 읽은 것으로 해 두고 |true|를 돌려주라@>
		}
	} else if k, r = keywordInList(s, 0, loc); k == len(s) {
		loc = r
		@<마지막으로 맞은...@>
	} else if k > 0 && r == null && tokenType() == backedUp @<바로 아래층에서 이어 견주어, 다 맞으면 맨 위층을 걷고 |true|를 돌려주라@>
}

@ @<마지막으로 맞은...@>=
curCs = 0; curCmd = curTok / 0o400; curChr = curTok % 0o400
return true

@ 맨 위층을 걷어 내면 아래층이 맨 위가 되므로, 읽는 자리는 그런 다음에 옮긴다.

@<바로 아래층에서 이어 견주어...@>=
{
	below := &inputStack[inputPtr-1] // 바로 아래층
	if below.stateField != tokenList {
		k, j = keywordInLine(s, k, below.locField, below.limitField)
	} else if below.locField != null {
		k, r = keywordInList(s, k, below.locField)
	}
	if k == len(s) {
		loc = null; endTokenList()
		if state != tokenList {
			loc = j; state = midLine
		} else {
			loc = r
		}
		@<마지막으로 맞은...@>
	}
@z

@x [26.489] l.10847
가정한다.

@y
가정한다.

원본의 |scanDimen|은 치수의 첫 토큰을 읽어 본 다음 그것을 되돌려 놓고 |scanInt|를 부른다. 그러면 |scanInt|는 방금 되돌린
바로 그 토큰을 다시 읽는다. 이 왕복을 없애려고 |scanInt|를 둘로 나누었다(2026년 11월 14일). 부호까지 읽는 앞부분은
|scanInt|에 남고, 첫 토큰이 |curTok|에 있다고 보고 나머지를 하는 부분이 |scanIntRest|다. 함수 |scanDimen|은 뒤의 것을 바로 부른다.

@z

@x [26.489] l.10851
	var negative bool // 답의 부호를 바꾸어야 하나?
@y
	var negative bool // 답의 부호를 바꾸어야 하나?
	@<공백도 부호도 아닌 다음 토큰을 얻고 |negative|를 알맞게 놓으라@>
	scanIntRest(negative)
}

func scanIntRest(negative bool) { // 첫 토큰을 이미 읽은 |scanInt|
@z

@x [26.489] l.10856
	radix = 0
	okSoFar = true
	@<공백도 부호도 아닌 다음 토큰을 얻고 |negative|를 알맞게 놓으라@>
@y
	var peeked bool // 수 다음의 토큰을 읽지 않고 들여다보기만 했나?
	radix = 0
	okSoFar = true
@z

@x [26.492] l.10914
@ 공백 토큰이 하나 있으면 삼키고, 아니면 읽은 토큰을 되돌린다.
@<선택적인 공백 하나를...@>=
getXToken()
if curCmd != spacer {
	backInput()
@y
@ 공백 토큰이 하나 있으면 삼키고, 아니면 읽은 토큰을 되돌린다. 공백이 아님을 읽지 않고 알 수 있으면 읽지도 않는다(\secref{peek}).
@<선택적인 공백 하나를...@>=
if !peekUnexpandable() {
	getXToken()
	if curCmd != spacer {
		backInput()
	}
@z

@x [26.493] l.10938
	if vacuous @<수가 없다는 데 놀라움을 나타내라@>@/ else if curCmd != spacer {
@y
	if vacuous @<수가 없다는 데 놀라움을 나타내라@>@/ else if curCmd != spacer && !peeked {
@z

@x [26.494] l.10977
		curVal = curVal*radix + d
@y
		curVal = curVal*radix + d
	}
	if radix == 10 && peekUnexpandable() && (curTok < zeroToken || curTok > zeroToken+9) {
		peeked = true // 숫자가 아니니 읽지 않고 그대로 둔다(\secref{peek})
		goto done
@z

@x [26.498] l.11029
	var f int32 // 분모가 $2^{16}$인 분수의 분자
@y
	var f int32 // 분모가 $2^{16}$인 분수의 분자
	var peeked bool // 소수 부분 다음의 토큰을 읽지 않고 들여다보기만 했나?
	var pointRead bool // 소수점이 치수의 첫 토큰이어서 이미 읽었나?
@z

@x [26.499] l.11051
때문이다.
@y
때문이다. 첫 토큰은 되돌리지 않고 |scanIntRest|에 그대로 넘긴다. 첫 토큰이 소수점이면 그것은 이미 읽은 것이므로,
|pointRead|에 적어 두어 소수 부분을 훑을 때 다시 읽지 않게 한다.
@z

@x [26.499] l.11057
		backInput()
@y
@z

@x [26.499] l.11061
		if curTok != pointToken {
			scanInt()
@y
		pointRead = curTok == pointToken
		if !pointRead {
			scanIntRest(false)
@z

@x [26.503] l.11122
	getToken() // |pointToken|을 다시 훑는다
	for {
@y
	if !pointRead {
		getToken() // |pointToken|을 다시 훑는다
	}
	peeked = false
	for {
		if peekUnexpandable() && (curTok > zeroToken+9 || curTok < zeroToken) {
			peeked = true // 숫자가 아니니 읽지 않고 그대로 둔다(\secref{peek})
			goto done1
		}
@z

@x [26.503] l.11144
	if curCmd != spacer {
@y
	if curCmd != spacer && !peeked {
@z

@x [26.506] l.11199
@ 단위 자리에 내부 치수가 올 수 있다. \.{2\\hsize}는 \.{\\hsize}의 두 배이고, \.{1.5em}의 \.{em}도 사실상 현재 글꼴의
@y
@ 다음 토큰이 내부 치수가 아님을 읽지 않고 알 수 있으면(\secref{peek}) 읽었다 되돌리는 일을 건너뛴다.
단위 자리에 내부 치수가 올 수 있다. \.{2\\hsize}는 \.{\\hsize}의 두 배이고, \.{1.5em}의 \.{em}도 사실상 현재 글꼴의
@z

@x [26.506] l.11203
@<공백도 호출도 아닌...@>
if curCmd < minInternal || curCmd > maxInternal {
	backInput()
} else {
	if mu {
		scanSomethingInternal(muVal, false)
		@<글루를 치수로...@>
		if curValLevel != muVal {
			muError()
		}
	} else {
		scanSomethingInternal(dimenVal, false)
	}
	v = curVal
	goto found
@y
if !peekUnexpandable() || curCmd >= minInternal && curCmd <= maxInternal {
	@<공백도 호출도 아닌...@>
	if curCmd < minInternal || curCmd > maxInternal {
		backInput()
	} else {
		if mu {
			scanSomethingInternal(muVal, false)
			@<글루를 치수로...@>
			if curValLevel != muVal {
				muError()
			}
		} else {
			scanSomethingInternal(dimenVal, false)
		}
		v = curVal
		goto found
	}
@z

@x [28.542] l.12064
func ifLineField(p pointer) int32        { return mem[p+1].sc }
func setIfLineField(p pointer, v int32) { mem[p+1].sc = v }
@y
func ifLineField(p pointer) int32        { return mem[(p+1)&maxHalfword].sc }
func setIfLineField(p pointer, v int32) { mem[(p+1)&maxHalfword].sc = v }
@z

@x [30.601] l.13250
func skipByte(q fourQuarters) quarterword { return q.b0 }
func nextChar(q fourQuarters) quarterword { return q.b1 }
func opByte(q fourQuarters) quarterword   { return q.b2 }
func remByte(q fourQuarters) quarterword  { return q.b3 }
@y
func skipByte(q fourQuarters) quarterword { return q.b0() }
func nextChar(q fourQuarters) quarterword { return q.b1() }
func opByte(q fourQuarters) quarterword   { return q.b2() }
func remByte(q fourQuarters) quarterword  { return q.b3() }
@z

@x [30.602] l.13267
func extTop(q fourQuarters) quarterword { return q.b0 } // 조립법의 |top| 조각
func extMid(q fourQuarters) quarterword { return q.b1 } // 조립법의 |mid| 조각
func extBot(q fourQuarters) quarterword { return q.b2 } // 조립법의 |bot| 조각
func extRep(q fourQuarters) quarterword { return q.b3 } // 조립법의 |rep| 조각
@y
func extTop(q fourQuarters) quarterword { return q.b0() } // 조립법의 |top| 조각
func extMid(q fourQuarters) quarterword { return q.b1() } // 조립법의 |mid| 조각
func extBot(q fourQuarters) quarterword { return q.b2() } // 조립법의 |bot| 조각
func extRep(q fourQuarters) quarterword { return q.b3() } // 조립법의 |rep| 조각
@z

@x [30.605] l.13327
var @!fontInfo [fontMemSize + 1]memoryWord // 글꼴 자료의 큰 모음
@y
const @!fontMemMask = 32767 // |fontMemSize| 이상인 가장 작은 $2^k-1$
const _ = uint(fontMemMask - fontMemSize) // 배열이 넘치면 여기서 컴파일이 멈춘다
var @!fontInfo [fontMemMask + 1]memoryWord // 글꼴 자료의 큰 모음
@z

@x [30.606] l.13348
|c|에 대한 |charInfo| 자료는 |fontInfo[charBase[f]+c].qqqq|에 있다. 그리고 |w|가 이 워드의 |widthIndex| 부분(|b0| 필드)이면
@y
|c|에 대한 |charInfo| 자료는 |fontInfo[charBase[f]+c].qqqq()|에 있다. 그리고 |w|가 이 워드의 |widthIndex| 부분(|b0| 필드)이면
@z

@x [30.610] l.13406
$$\hbox{|fontInfo[widthBase[f]+fontInfo[charBase[f]+c].qqqq.b0].sc|}$$
@y
$$\hbox{|fontInfo[widthBase[f]+fontInfo[charBase[f]+c].qqqq().b0()].sc|}$$
@z

@x [30.610] l.13421
빠른 코드가 되기를 바란다.
@y
빠른 코드가 되기를 바란다. 그래서 표 |eqtb|의 필드 함수들처럼(\secref{xeq-level}) 인덱스를 |fontMemMask|로 가려
경계 검사를 뺀다.
@z

@x [30.610] l.13426
	return fontInfo[charBase[f]+c].qqqq
}
func charWidth(f internalFontNumber, q fourQuarters) scaled {
	return fontInfo[widthBase[f]+q.b0].sc
}
func charExists(q fourQuarters) bool { return q.b0 > minQuarterword }
func charItalic(f internalFontNumber, q fourQuarters) scaled {
	return fontInfo[italicBase[f]+(qo(q.b2))/4].sc
}
func heightDepth(q fourQuarters) int32 { return qo(q.b1) }
func charHeight(f internalFontNumber, hd int32) scaled {
	return fontInfo[heightBase[f]+(hd)/16].sc
}
func charDepth(f internalFontNumber, hd int32) scaled {
	return fontInfo[depthBase[f]+(hd)%16].sc
}
func charTag(q fourQuarters) int32 { return (qo(q.b2)) % 4 }
@y
	return *fontInfo[(charBase[f]+c)&fontMemMask].qqqq()
}
func charWidth(f internalFontNumber, q fourQuarters) scaled {
	return fontInfo[(widthBase[f]+q.b0())&fontMemMask].sc
}
func charExists(q fourQuarters) bool { return q.b0() > minQuarterword }
func charItalic(f internalFontNumber, q fourQuarters) scaled {
	return fontInfo[(italicBase[f]+(qo(q.b2()))/4)&fontMemMask].sc
}
func heightDepth(q fourQuarters) int32 { return qo(q.b1()) }
func charHeight(f internalFontNumber, hd int32) scaled {
	return fontInfo[(heightBase[f]+(hd)/16)&fontMemMask].sc
}
func charDepth(f internalFontNumber, hd int32) scaled {
	return fontInfo[(depthBase[f]+(hd)%16)&fontMemMask].sc
}
func charTag(q fourQuarters) int32 { return (qo(q.b2())) % 4 }
@z

@x [30.612] l.13451
nullCharacter.b0 = minQuarterword
nullCharacter.b1 = minQuarterword
nullCharacter.b2 = minQuarterword
nullCharacter.b3 = minQuarterword
@y
nullCharacter.setB0(minQuarterword)
nullCharacter.setB1(minQuarterword)
nullCharacter.setB2(minQuarterword)
nullCharacter.setB3(minQuarterword)
@z

@x [30.613] l.13468
	return fontInfo[kernBase[f]+256*opByte(q)+remByte(q)].sc
@y
	return fontInfo[(kernBase[f]+256*opByte(q)+remByte(q))&fontMemMask].sc
@z

@x [30.622] l.13646
	fget(); a = fbyte(); qw.b0 = qi(a)
	fget(); b = fbyte(); qw.b1 = qi(b)
	fget(); c = fbyte(); qw.b2 = qi(c)
	fget(); d = fbyte(); qw.b3 = qi(d)
@y
	fget(); a = fbyte(); qw.setB0(qi(a))
	fget(); b = fbyte(); qw.setB1(qi(b))
	fget(); c = fbyte(); qw.setB2(qi(c))
	fget(); d = fbyte(); qw.setB3(qi(d))
@z

@x [30.627] l.13748
	storeFourQuarters(&fontInfo[k].qqqq)
@y
	storeFourQuarters(fontInfo[k].qqqq())
@z

@x [30.633] l.13854
		storeFourQuarters(&fontInfo[k].qqqq)
@y
		storeFourQuarters(fontInfo[k].qqqq())
@z

@x [30.636] l.13913
	storeFourQuarters(&fontInfo[k].qqqq)
@y
	storeFourQuarters(fontInfo[k].qqqq())
@z

@x [32.657] l.14522
수 있기 때문이다.
@y
수 있기 때문이다. \GO/가 바로 그렇다. 바이트 배열의 구간은 그대로 슬라이스가 되어 파일에 한 번에 쓸 수 있다(다음 절).
@z

@x [32.657] l.14526
var @!dviBuf [dviBufSize + 1]eightBits // \.{DVI} 출력을 위한 버퍼
@y
var @!dviBuf [dviBufSize + 1]byte // \.{DVI} 출력을 위한 버퍼
@z

@x [32.659] l.14545
시스템 호출 한 번으로 내보내는 효율적인 방법을 쓸 수 있다.
@y
시스템 호출 한 번으로 내보내는 효율적인 방법을 쓸 수 있다. 여기서는 구간 |dviBuf[a:b+1]|을 슬라이스로 넘겨
한 번에 쓴다. 바이트마다 |bPut|을 부르던 예전에는 긴 문서에서 이 일에만 조판 시간의 5\pct!쯤이 들었다(2026년 10월 31일).
@z

@x [32.659] l.14552
	var k dviIndex
	for k = a; k <= b; k++ {
		bPut(&dviFile, dviBuf[k])
	}
@y
	dviFile.w.Write(dviBuf[a : b+1])
@z

@x [32.660] l.14563
	dviBuf[dviPtr] = x
@y
	dviBuf[dviPtr] = byte(x)
@z

@x [32.664] l.14628
@ 다음은 글꼴 정의를 내보내는 프로시저다. \TeX82는 작업 하나에 서로 다른 글꼴을 많아야 256개만 쓰므로 명령 코드로는 언제나
|fntDef1|을 쓴다.
@y
@ \seclabel{font-def}다음은 글꼴 정의를 내보내는 프로시저다. \TeX82는 작업 하나에 서로 다른 글꼴을 많아야 256개만 쓰므로 명령 코드로는 언제나
|fntDef1|을 쓴다. 명령 코드와 글꼴 번호 뒤의 바이트들은 글꼴을 처음 쓸 때 본체가 함수 |fontDefBytes|로 만들어 배열
|dviFontBytes|에 넣어 둔다(\secref{dvi-ops}). 글꼴의 정보와 이름은 본체의 배열들에 있으므로, 쪽을 내보내는 고루틴이 그것을
직접 읽지 않게 하려는 것이다. 글꼴 하나의 정보는 불러들인 뒤로 바뀌지 않으니 미리 만들어 두어도 된다.
@z

@x [32.664] l.14633
	var k poolPointer // |strPool|의 인덱스
	dviOut(fntDef1)
	dviOut(f - fontBase - 1)
	dviOut(qo(fontCheck[f].b0))
	dviOut(qo(fontCheck[f].b1))
	dviOut(qo(fontCheck[f].b2))
	dviOut(qo(fontCheck[f].b3))
	dviFour(fontSize[f])
	dviFour(fontDsize[f])
	dviOut(length(fontArea[f]))
	dviOut(length(fontName[f]))
	@<내부 번호가 |f|인 글꼴의 이름을 출력하라@>
}

@ 글꼴 이름은 영역과 이름을 차례로 내보낸다.
@<내부 번호가 |f|인...@>=
for k = strStart[fontArea[f]]; k <= strStart[fontArea[f]+1]-1; k++ {
	dviOut(so(strPool[k]))
}
for k = strStart[fontName[f]]; k <= strStart[fontName[f]+1]-1; k++ {
	dviOut(so(strPool[k]))
@y
	dviOut(fntDef1)
	dviOut(f - fontBase - 1)
	for _, b := range dviFontBytes[f] {
		dviOut(int32(b))
	}
}

func fontDefBytes(f internalFontNumber) []byte {
	var k poolPointer // |strPool|의 인덱스
	q := fontCheck[f]
	b := []byte{byte(qo(q.b0())), byte(qo(q.b1())), byte(qo(q.b2())), byte(qo(q.b3()))}
	for _, x := range [...]int32{fontSize[f], fontDsize[f]} {
		b = append(b, byte(x>>24), byte(x>>16), byte(x>>8), byte(x))
	}
	b = append(b, byte(length(fontArea[f])), byte(length(fontName[f])))
	@<내부 번호가 |f|인 글꼴의 이름을 출력하라@>
	return b
}

@ 글꼴 이름은 영역과 이름을 차례로 내보낸다. 정수를 바이트 넷으로 쪼갤 때는 |dviFour|와 같은 차례, 곧 높은 바이트부터
적는다. 음수이면 2의 보수다.
@<내부 번호가 |f|인...@>=
for k = strStart[fontArea[f]]; k <= strStart[fontArea[f]+1]-1; k++ {
	b = append(b, byte(so(strPool[k])))
}
for k = strStart[fontName[f]]; k <= strStart[fontName[f]+1]-1; k++ {
	b = append(b, byte(so(strPool[k])))
@z

@x [32.667] l.14712
func location(p pointer) int32        { return mem[p+2].sc } // 움직임 명령의 \.{DVI} 바이트 번호
func setLocation(p pointer, v int32) { mem[p+2].sc = v }
@y
func location(p pointer) int32        { return mem[(p+2)&maxHalfword].sc } // 움직임 명령의 \.{DVI} 바이트 번호
func setLocation(p pointer, v int32) { mem[(p+2)&maxHalfword].sc = v }
@z

@x [32.669] l.14736
	q = getNode(movementNodeSize) // 스택의 맨 위를 위한 새 노드
@y
	q = getMovementNode() // 스택의 맨 위를 위한 새 노드
@z

@x [32.678] l.14929
		freeNode(p, movementNodeSize)
@y
		freeMovementNode(p)
@z

@x [32.678] l.14938
		freeNode(p, movementNodeSize)
@y
		freeMovementNode(p)
@z

@x [32.679] l.14955
@<전역 변수@>=
func synchH() {
	if curH != dviH {
		movement(curH-dviH, right1)
		dviH = curH
@y
이 판에서는 두 쌍을 서로 다른 고루틴이 맡을 수 있다(\secref{dvi-goroutine}). |curH|와 |curV|는 박스를 훑는 본체의
것이고, |dviH|, |dviV|, |dviF|, |curS|는 \.{DVI} 바이트를 만드는 쪽의 것이다. 그래서 |synchH|와 |synchV|는 직접 움직이지
않고, |dviH=curH|나 |dviV=curV|가 되게 하라는 명령을 낸다. 실제로 움직이는 것은 |dviSynchH|와 |dviSynchV|다.

@<전역 변수@>=
func synchH() {
	if shipAsync {
		dviOps = append(dviOps, opSynchH, curH)
	} else {
		dviSynchH(curH)
@z

@x [32.679] l.14964
	if curV != dviV {
		movement(curV-dviV, down1)
		dviV = curV
@y
	if shipAsync {
		dviOps = append(dviOps, opSynchV, curV)
	} else {
		dviSynchV(curV)
@z

@x [32.680] l.14976
단위를 정하는 수와 \.{\\mag}, 그리고 `\.{ TeX output 1776.07.04:1200}' 같은 주석이 들어간다.
@<|shipOut|을 시작할 때 변수들을 초기화하라@>=
dviH = 0
dviV = 0
curH = hOffset()
dviF = nullFont
ensureDVIOpen()
if totalPages == 0 {
	dviOut(pre)
	dviOut(idByte) // 서문을 출력한다
@^preamble of \.{DVI} file@>
	dviFour(25400000)
	dviFour(473628672) // sp를 위한 변환 비율
	prepareMag()
	dviFour(mag()) // 확대 배율이 얼어붙는다
@y
단위를 정하는 수와 \.{\\mag}, 그리고 `\.{ TeX output 1776.07.04:1200}' 같은 주석이 들어간다. 서문과 |bop|는 명령
|opPageBegin| 하나로 낸다(\secref{ship-begin}). 명령에는 \.{\\count0}부터 \.{\\count9}까지의 값을 담고, 첫 쪽이면 확대
배율과 주석 문자열도 담는다. 주석은 문자열 풀에서 만들어야 하므로 본체가 만든다.
@^preamble of \.{DVI} file@>
@<|shipOut|을 시작할 때 변수들을 초기화하라@>=
ensureDVIOpen()
@<이 쪽을 고루틴에게 맡길지 정하라@>
curH = hOffset()
dviOps = append(dviOps, opPageBegin)
for k = 0; k <= 9; k++ {
	dviOps = append(dviOps, count(k))
}
if pagesBegun == 0 {
	prepareMag()
@z

@x [32.680] l.15003
	dviOut(curLength())
	for s = strStart[strPtr]; s <= poolPtr-1; s++ {
		dviOut(so(strPool[s]))
	}
	poolPtr = strStart[strPtr] // 현재 문자열을 비운다
}
@y
	dviOps = append(dviOps, curLength(), mag())
	for s = strStart[strPtr]; s <= poolPtr-1; s++ {
		dviOps = append(dviOps, so(strPool[s]))
	}
	poolPtr = strStart[strPtr] // 현재 문자열을 비운다
} else {
	dviOps = append(dviOps, -1)
}
flushOps()
pagesBegun++
@z

@x [32.682] l.15019
@ 재귀 프로시저 |hlistOut|과 |vlistOut|에는 저마다 지역 변수 |saveH|와 |saveV|가 있어서, 새 재귀 수준에 들어가기 바로 전의
|dviH|와 |dviV| 값을 담아 둔다. 사실상 \TeX의 실행 시간 스택에 쌓인 |saveH|와 |saveV|의 값들은, \.{DVI}를 읽는 프로그램이
|push|로 좌표 스택에 쌓을 |h|와 |v|의 값들에 해당한다.
@y
@ 재귀 프로시저 |hlistOut|과 |vlistOut|은 새 재귀 수준에 들어가기 바로 전에 |dviH|와 |dviV|를 담아 두라는 명령을 내고,
돌아오면 되살리라는 명령을 낸다. 원래는 지역 변수 |saveH|와 |saveV|에 담았지만, 이제 그 값들은 명령을 실행하는 쪽의 스택
|dviHV|에 쌓인다(\secref{dvi-goroutine}). 그 스택에 쌓인 값들은 \.{DVI}를 읽는 프로그램이 |push|로 좌표 스택에 쌓을 |h|와
|v|의 값들에 해당한다.
@z

@x [32.682] l.15029
	var saveH, saveV scaled // |dviH|와 |dviV|가 꺼내져 돌아갈 값
@y
	var saveH scaled // 리더 박스를 놓기 전의 |curH|
@z

@x [32.682] l.15034
	var saveLoc int32 // 들어올 때의 \.{DVI} 바이트 위치
@y
@z

@x [32.682] l.15046
	curS++
	if curS > 0 {
		dviOut(push)
	}
	if curS > maxPush {
		maxPush = curS
	}
	saveLoc = dviOffset + dviPtr; baseLine = curV; leftEdge = curH
	for p != null @<|hlistOut|에서 노드 |p|를 출력하고 다음 노드로 옮겨 가라@>
	pruneMovements(saveLoc)
	if curS > 0 {
		dviPop(saveLoc)
	}
	curS--
@y
	outBoxBegin(); baseLine = curV; leftEdge = curH
	for p != null @<|hlistOut|에서 노드 |p|를 출력하고 다음 노드로 옮겨 가라@>
	outBoxEnd()
@z

@x [32.683] l.15078
			if f != dviF @<글꼴 |dviF|를 |f|로 바꾸라@>
			if c >= qi(128) {
				dviOut(set1)
			}
			dviOut(qo(c))
@y
			@<글꼴 |f|의 문자 |c|를 놓으라는 명령을 내라@>
@z

@x [32.683] l.15089
		dviH = curH
@y
		@<|dviH=curH|로 놓으라는 명령을 내라@>
@z

@x [32.684] l.15093
@ 글꼴을 바꾸는 명령을 내보낸다. 이 글꼴을 처음 쓰는 것이면 먼저 글꼴 정의를 내보낸다. 글꼴 번호가 64 이하이면 한
바이트짜리 \ID{fntNum} 명령을 쓴다.
@y
@ 문자 하나를 놓는 명령은 워드 |f*256+c| 하나다(\secref{dvi-ops}). 글꼴 |f|를 처음 쓰는 것이면 글꼴 정의의 바이트들을
먼저 만들어 |dviFontBytes|에 넣어 둔다. 글꼴 정보를 읽는 일은 본체에서 해야 하기 때문이다(\secref{font-def}).

@<글꼴 |f|의 문자 |c|를...@>=
if dviFontBytes[f] == nil {
	dviFontBytes[f] = fontDefBytes(f)
}
if shipAsync {
	dviOps = append(dviOps, f*256+c)
} else {
	dviChar(f, c)
}

@ 문자들을 놓고 나면 |dviH|는 |curH|와 같아진다. 문자 명령은 너비를 모르므로 그 값을 알려 준다.

@<|dviH=curH|로...@>=
if shipAsync {
	dviOps = append(dviOps, opSetH, curH)
} else {
	dviH = curH
}

@ 글꼴을 바꾸는 명령을 내보낸다. 함수 |dviChar|의 일부다. 이 글꼴을 처음 쓰는 것이면 먼저 글꼴 정의를 내보낸다. 글꼴
번호가 64 이하이면 한 바이트짜리 \ID{fntNum} 명령을 쓴다.
@z

@x [32.686] l.15137
내보내고, 돌아오면 |dviH|와 |dviV|를 되살린 다음 박스의 너비만큼 오른쪽으로 간다.
@y
내보내고, 돌아오면 |dviH|와 |dviV|를 되살리라는 명령을 낸 다음 박스의 너비만큼 오른쪽으로 간다.
@z

@x [32.686] l.15142
	saveH = dviH
	saveV = dviV
@y
	outSaveHV()
@z

@x [32.686] l.15152
	dviH = saveH
	dviV = saveV
@y
	outRestoreHV()
@z

@x [32.687] l.15172
	dviOut(setRule)
	dviFour(ruleHt)
	dviFour(ruleWd)
	curV = baseLine
	dviH += ruleWd
@y
	if shipAsync {
		dviOps = append(dviOps, opSetRule, ruleHt, ruleWd)
	} else {
		dviSetRule(ruleHt, ruleWd)
	}
	curV = baseLine
@z

@x [32.692] l.15297
지정하는 데 드는 바이트 수를 줄이려는 것이다.
@y
지정하는 데 드는 바이트 수를 줄이려는 것이다. 원래는 |synchH| 바로 뒤의 |dviH|를 |saveH|에 담았는데, 그때는 |dviH=curH|이므로
이제는 |curH|를 담는다. 본체는 |dviH|를 모르기 때문이다.
@z

@x [32.692] l.15303
	saveV = dviV
	synchH()
	saveH = dviH
@y
	synchH()
	saveH = curH
	outSaveHV()
@z

@x [32.692] l.15315
	dviV = saveV
	dviH = saveH
@y
	outRestoreHV()
@z

@x [32.693] l.15327
	var saveH, saveV scaled // |dviH|와 |dviV|가 꺼내져 돌아갈 값
@y
	var saveV scaled // 하위 박스나 리더 박스의 기준선의 |curV|
@z

@x [32.693] l.15332
	var saveLoc int32 // 들어올 때의 \.{DVI} 바이트 위치
@y
@z

@x [32.693] l.15344
	curS++
	if curS > 0 {
		dviOut(push)
	}
	if curS > maxPush {
		maxPush = curS
	}
	saveLoc = dviOffset + dviPtr; leftEdge = curH; curV -= height(thisBox)
	topEdge = curV
	for p != null @<|vlistOut|에서 노드 |p|를 출력하고 다음 노드로 옮겨 가라@>
	pruneMovements(saveLoc)
	if curS > 0 {
		dviPop(saveLoc)
	}
	curS--
@y
	outBoxBegin(); leftEdge = curH; curV -= height(thisBox)
	topEdge = curV
	for p != null @<|vlistOut|에서 노드 |p|를 출력하고 다음 노드로 옮겨 가라@>
	outBoxEnd()
@z

@x [32.696] l.15403
	saveH = dviH
	saveV = dviV
@y
	saveV = curV
	outSaveHV()
@z

@x [32.696] l.15412
	dviH = saveH
	dviV = saveV
@y
	outRestoreHV()
@z

@x [32.697] l.15429
	dviOut(putRule)
	dviFour(ruleHt)
	dviFour(ruleWd)
@y
	if shipAsync {
		dviOps = append(dviOps, opPutRule, ruleHt, ruleWd)
	} else {
		dviPutRule(ruleHt, ruleWd)
	}
@z

@x [32.701] l.15504
	saveH = dviH
	curV += height(leaderBox)
	synchV()
	saveV = dviV
@y
	curV += height(leaderBox)
	synchV()
	saveV = curV
	outSaveHV()
@z

@x [32.701] l.15517
	dviV = saveV
	dviH = saveH
@y
	outRestoreHV()
@z

@x [32.702] l.15527
	var pageLoc int32 // 현재 |bop|의 위치
@y
@z

@x [32.704] l.15595
\.{\\hoffset}과 \.{\\voffset}만큼 옮긴 자리에서 박스를 내보낸 다음 |eop|를 적는다.
@y
\.{\\hoffset}과 \.{\\voffset}만큼 옮긴 자리에서 박스를 내보낸 다음 |eop|를 적는다. 이 판에서는 이 일들도 명령으로 낸다.
비동기식이면 쪽을 다 훑은 뒤, 명령이 넉넉히 쌓였을 때 고루틴에게 넘긴다(\secref{dvi-goroutine}).
@z

@x [32.704] l.15599
pageLoc = dviOffset + dviPtr
dviOut(bop)
for k = 0; k <= 9; k++ {
	dviFour(count(k))
}
dviFour(lastBop)
lastBop = pageLoc
@y
@z

@x [32.704] l.15613
dviOut(eop)
totalPages++
curS = -1
@y
dviOps = append(dviOps, opPageEnd)
if !shipAsync {
	flushOps()
} else if len(dviOps) >= dviBatch {
	sendPages()
}
@z

@x [32.706] l.15646
@ 프로그램이 끝날 때는 후문을 써서 일을 마무리해야 한다. 쪽 수 |totalPages|가 0이면 \.{DVI} 파일은 한 번도 열리지 않았다. 그 값이
65536 이상이면 \.{DVI} 파일은 거짓말을 할 것이다. 그리고 |maxPush>=65536|이면 사용자는 무슨 혼돈이 뒤따르든 받아 마땅하다.
출력 루틴이 도중에 중단되었다면 아직 닫지 않은 |push|와 쪽을 먼저 닫는다.
@y
@ \seclabel{dvi-finish}프로그램이 끝날 때는 후문을 써서 일을 마무리해야 한다. 쪽 수 |totalPages|가 0이면 \.{DVI} 파일은 한 번도 열리지 않았다. 그 값이
65536 이상이면 \.{DVI} 파일은 거짓말을 할 것이다. 그리고 |maxPush>=65536|이면 사용자는 무슨 혼돈이 뒤따르든 받아 마땅하다.
출력 루틴이 도중에 중단되었다면 아직 닫지 않은 |push|와 쪽을 먼저 닫는다. 그 전에 고루틴이 받은 쪽을 모두 내보낼 때까지
기다린다(\secref{dvi-goroutine}). 쪽을 내보내는 도중에 치명적인 오류로 여기 왔다면 아직 넘기지 않은 반쪽짜리 명령도 이때
넘긴다. 그러면 \.{DVI} 파일에는 원래처럼 오류가 난 자리까지가 남는다.
@z

@x [32.706] l.15652
@<\.{DVI} 파일을 마무리하라@>=
@y
@<\.{DVI} 파일을 마무리하라@>=
waitDVI()
@z

@x [32.708] l.15713
	fontPtr--
@y
	fontPtr--
}

@ \seclabel{dvi-goroutine}여기까지가 원본의 쪽 내보내기다. 이 판에서는 그 일을 두 고루틴이 나누어 한다(2026년 10월
31일). 쪽 하나를 내보내는 데에는 일이 두 가지 섞여 있다. 하나는 박스를 훑으며 글루를 계산하고, 리더를 되풀이하고,
\.{\\write}를 전개하고, \.{\\special}의 문자열을 만드는 일이다. 이것은 \TeX의 나머지 상태와 얽혀 있으므로 본체가 원래 순서대로
해야 한다. 다른 하나는 그 결과를 \.{DVI} 바이트로 바꾸는 일이다. 움직임을 |w|, |x|, |y|, |z|로 줄이고(\secref{movement}),
글꼴을 바꾸고, |push|와 |pop|을 맞추고, 버퍼를 파일에 쓴다. 이 일은 |dviH|, |dviV|, |dviF|, |curS|, 움직임 스택, 버퍼처럼 이
일에만 쓰는 변수만 건드린다. 긴 문서에서 조판 시간의 6\pct!쯤이 여기에 든다.

그래서 본체는 두 번째 일을 직접 하지 않고 작은 {\it \.{DVI} 명령\/}으로 적어 둔다. 쪽을 다 훑으면 명령들을 채널로 따로 도는
고루틴에게 넘기고, 고루틴이 그것을 실행하는 동안 본체는 다음 쪽을 조판한다. 명령을 실행하는 함수는 원래 코드에서 그대로
옮겨 왔으므로 \.{DVI} 파일은 한 바이트도 달라지지 않는다. 쪽을 내보내는 도중에 치명적인 오류가 나도 그때까지 쌓인 명령만
실행하면 원래와 똑같은 반쪽짜리 쪽이 남고, 후문이 그것을 닫는다(\secref{dvi-finish}).

하나 달라지는 것이 있다. 움직임 노드는 원래 |getNode|로 |mem|에서 얻는데, 고루틴은 본체와 함께 |mem|의 할당기를 쓸 수
없다. 그래서 고루틴은 배열 |mem|에서 \TeX이 쓰지 않는 |memMax| 뒤쪽에서 움직임 노드를 얻는다(\secref{mem-array}). 그러면
본체의 가변 크기 메모리에서 노드 몇 개가 잠깐 할당되었다가 풀리는 일이 일어나지 않는다. 사용량은 어차피 쪽을 마치면 그대로
돌아오지만, 빈자리 목록의 모양은 조금 달라질 수 있다. 이 차이가 드러날 수 있는 곳은 메모리 통계뿐이므로,
\.{\\tracingstats}가 양수이면 쪽을 예전처럼 본체에서 바로 내보낸다. 이렇게 한 쪽씩 동기식과 비동기식을 고르는 것은
\secref{ship-mode}에서 한다.

@ \seclabel{dvi-ops}\.{DVI} 명령은 |int32|의 슬라이스 |dviOps|에 쌓는다. 가장 흔한 명령인 문자 놓기는 워드 하나 |f*256+c|로
적고, 나머지 명령은 음수 코드 하나 뒤에 인자를 붙인다. 문자 명령은 늘 0 이상이므로 둘을 헷갈릴 일이 없다.

@<정의@>=
const (
	@!opSynchH = -1 - iota // |dviSynchH(h)|; 인자 |h|
	@!opSynchV // |dviSynchV(v)|; 인자 |v|
	@!opSetH // |dviH=h|; 인자 |h|
	@!opSaveHV // |dviSaveHV()|
	@!opRestoreHV // |dviRestoreHV()|
	@!opBoxBegin // |dviBoxBegin()|
	@!opBoxEnd // |dviBoxEnd()|
	@!opSetRule // |dviSetRule(ht,wd)|; 인자 |ht|, |wd|
	@!opPutRule // |dviPutRule(ht,wd)|; 인자 |ht|, |wd|
	@!opSpecial // |xxx1|이나 |xxx4|; 인자 $n$과 바이트 $n$개
	@!opPageBegin // 서문과 |bop|; \secref{ship-begin}
	@!opPageEnd // |eop|
)

@ 쪽 하나를 동기식으로 내보낼지 비동기식으로 내보낼지는 |shipAsync|가 정한다. 동기식이면 명령을 쌓는 함수가 쌓지 않고
곧바로 실행 함수를 부르므로, 원래의 쪽 내보내기와 똑같은 순서로 일이 일어난다. 전역 변수 |pagesBegun|은 본체가 시작한 쪽의
수다. 첫 쪽에 서문을 붙일지 알려고 원래는 |totalPages|를 보았지만, 그 변수는 이제 고루틴의 것이다.

@<전역 변수@>=
var @!dviOps []int32 // 아직 실행하지 않은 \.{DVI} 명령들
var @!shipAsync bool // 지금 쪽을 고루틴에게 맡기는가?
var @!pagesBegun int32 // 본체가 내보내기 시작한 쪽의 수
var @!dviFontBytes [fontMax + 1][]byte // 글꼴 정의의 바이트들, 처음 쓸 때 만든다

@ 동기식일 때 쌓인 명령을 곧바로 실행하는 함수다. 명령을 낱낱이 쌓지 않고 몇 개를 한꺼번에 쌓는 곳(서문, |eop|, \.{\\special})에서 부른다.

@<함수들@>=
func flushOps() {
	if !shipAsync {
		dviExec(dviOps)
		dviOps = dviOps[:0]
	}
}

@ 박스 하나의 시작과 끝, 그리고 |dviH|와 |dviV|의 저장과 복원은 |hlistOut|과 |vlistOut|이 둘 다 하므로 함수로 둔다. 모양은
모두 같다. 비동기식이면 명령을 쌓고, 동기식이면 실행한다.

@<함수들@>=
func outBoxBegin() {
	if shipAsync {
		dviOps = append(dviOps, opBoxBegin)
	} else {
		dviBoxBegin()
	}
}

func outBoxEnd() {
	if shipAsync {
		dviOps = append(dviOps, opBoxEnd)
	} else {
		dviBoxEnd()
	}
}

func outSaveHV() {
	if shipAsync {
		dviOps = append(dviOps, opSaveHV)
	} else {
		dviSaveHV()
	}
}

func outRestoreHV() {
	if shipAsync {
		dviOps = append(dviOps, opRestoreHV)
	} else {
		dviRestoreHV()
	}
}

@ 이제 명령을 실행하는 쪽이다. 함수 |dviSynchH|와 |dviSynchV|는 원래의 |synchH|와 |synchV|에서 |curH|와 |curV| 자리에
인자를 받게 한 것이다.

@<함수들@>=
func dviSynchH(h scaled) {
	if h != dviH {
		movement(h-dviH, right1)
		dviH = h
	}
}

func dviSynchV(v scaled) {
	if v != dviV {
		movement(v-dviV, down1)
		dviV = v
	}
}

func dviChar(f internalFontNumber, c quarterword) { // 문자 하나를 놓는다
	if f != dviF @<글꼴 |dviF|를 |f|로 바꾸라@>
	if c >= qi(128) {
		dviOut(set1)
	}
	dviOut(qo(c))
}

@ 원래 |hlistOut|과 |vlistOut|의 지역 변수였던 |saveLoc|, |saveH|, |saveV|는 이제 실행하는 쪽의 스택 |dviLocs|와 |dviHV|에
쌓는다. 원래는 \TeX의 실행 시간 스택에 쌓이던 것이다. 박스 하나를 시작할 때는 |push|를 내보내고 그 자리를 기억해 두며,
끝낼 때는 움직임 스택을 그 자리까지 잘라 내고 |pop|을 내보낸다. 아무것도 내보내지 않은 박스이면 |dviPop|이 |push|를 도로
지운다.

@<전역 변수@>=
var @!dviLocs []int32 // 열려 있는 박스들이 시작한 \.{DVI} 바이트 위치
var @!dviHV []scaled // 저장해 둔 |dviH|와 |dviV|의 짝들

@ @<함수들@>=
func dviBoxBegin() {
	curS++
	if curS > 0 {
		dviOut(push)
	}
	if curS > maxPush {
		maxPush = curS
	}
	dviLocs = append(dviLocs, dviOffset+dviPtr)
}

func dviBoxEnd() {
	l := dviLocs[len(dviLocs)-1]
	dviLocs = dviLocs[:len(dviLocs)-1]
	pruneMovements(l)
	if curS > 0 {
		dviPop(l)
	}
	curS--
}

func dviSaveHV() { dviHV = append(dviHV, dviH, dviV) }

func dviRestoreHV() {
	n := len(dviHV)
	dviH, dviV = dviHV[n-2], dviHV[n-1]
	dviHV = dviHV[:n-2]
}

@ 괘선은 가로 목록에서는 |setRule|로 놓고 오른쪽으로 움직이며, 세로 목록에서는 |putRule|로 놓기만 한다.

@<함수들@>=
func dviSetRule(ht, wd scaled) {
	dviOut(setRule)
	dviFour(ht)
	dviFour(wd)
	dviH += wd
}

func dviPutRule(ht, wd scaled) {
	dviOut(putRule)
	dviFour(ht)
	dviFour(wd)
}

@ \seclabel{dvi-exec}함수 |dviExec|은 쌓인 명령들을 차례로 실행한다. 비동기식이면 고루틴이 쪽마다 한 번 부르고, 동기식이면
본체가 명령 몇 개마다 부른다. 실행에 쓰는 함수는 모두 앞의 것들이다.

@<함수들@>=
func dviExec(ops []int32) {
	for i := 0; i < len(ops); i++ {
		x := ops[i]
		if x >= 0 {
			dviChar(x>>8, x&0xFF); continue
		}
		switch x {
		case opSynchH: i++; dviSynchH(ops[i])
		case opSynchV: i++; dviSynchV(ops[i])
		case opSetH: i++; dviH = ops[i]
		case opSaveHV: dviSaveHV()
		case opRestoreHV: dviRestoreHV()
		case opBoxBegin: dviBoxBegin()
		case opBoxEnd: dviBoxEnd()
		case opSetRule: dviSetRule(ops[i+1], ops[i+2]); i += 2
		case opPutRule: dviPutRule(ops[i+1], ops[i+2]); i += 2
		case opSpecial: @<\.{\\special}의 바이트들을 내보내라@>
		case opPageBegin: @<쪽을 시작하라@>
		case opPageEnd: dviOut(eop); totalPages++; curS = -1
		}
	}
}

@ 명령 |opSpecial|의 인자는 바이트 수 $n$과 바이트들이다. 원래의 |specialOut|처럼 256바이트보다 짧으면 |xxx1|을, 아니면
|xxx4|를 쓴다.

@<\.{\\special}의 바이트들을...@>=
n := int(ops[i+1])
if n < 256 {
	dviOut(xxx1); dviOut(int32(n))
} else {
	dviOut(xxx4); dviFour(int32(n))
}
for _, b := range ops[i+2 : i+2+n] {
	dviOut(b)
}
i += 1 + n

@ \seclabel{ship-begin}명령 |opPageBegin|의 인자는 \.{\\count0}부터 \.{\\count9}까지의 값 열 개와 주석의 길이 $n$이다.
첫 쪽이 아니면 $n=-1$이고, 첫 쪽이면 그 뒤에 확대 배율과 주석의 바이트 $n$개가 온다. 첫 쪽이면 서문을 먼저 내보낸다.
@^preamble of \.{DVI} file@>

@<쪽을 시작하라@>=
dviH = 0; dviV = 0; dviF = nullFont
n := int(ops[i+11])
if n >= 0 {
	dviOut(pre); dviOut(idByte)
	dviFour(25400000); dviFour(473628672) // sp를 위한 변환 비율
	dviFour(ops[i+12]) // 확대 배율이 얼어붙는다
	dviOut(int32(n))
	for _, b := range ops[i+13 : i+13+n] {
		dviOut(b)
	}
}
pageLoc := dviOffset + dviPtr // 현재 |bop|의 위치
dviOut(bop)
for _, x := range ops[i+1 : i+11] {
	dviFour(x)
}
dviFour(lastBop)
lastBop = pageLoc
i += 11 + max(n+1, 0)

@ 움직임 노드를 얻고 돌려주는 함수다. 동기식이면 원래처럼 |getNode|와 |freeNode|를 쓴다. 비동기식이면 배열 |mem|에서
|memMax| 뒤쪽을 고루틴의 몫으로 쓴다. 노드 크기가 하나뿐이므로 할당기는 간단하다. 돌려받은 노드는 |movFree|에서 시작하는
목록에 꿰어 두었다가 다시 쓰고, 그 목록이 비면 |movHi|를 늘려 새 노드를 만든다. 이 영역은 |maxHalfword-memMax|워드므로,
|memMax=5000000|이면 삼백만 워드가 넘는다. 움직임 노드가 그만큼 쌓이는 쪽이라면 동기식으로도 메모리가
넘쳤을 것이다.

플래그 |dviPrivate|는 지금 실행하는 쪽이 고루틴인지 알려 준다. 이 변수와 영역은 실행하는 쪽만 건드린다.

@<전역 변수@>=
var @!dviPrivate bool // 움직임 노드를 |memMax| 뒤쪽에서 얻는가?
var @!movFree pointer // 돌려받은 움직임 노드의 목록
var @!movHi pointer = memMax + 1 // 아직 쓰지 않은 첫 워드

@ @<함수들@>=
func getMovementNode() pointer {
	if !dviPrivate {
		return getNode(movementNodeSize)
	}
	if movFree != null {
		q := movFree
		movFree = link(q)
		return q
	}
	if movHi+movementNodeSize-1 > maxHalfword {
		panic("movement nodes exhausted the area above memMax")
	}
	q := movHi
	movHi += movementNodeSize
	return q
}

func freeMovementNode(p pointer) {
	if !dviPrivate {
		freeNode(p, movementNodeSize); return
	}
	setLink(p, movFree)
	movFree = p
}

@ \seclabel{ship-mode}쪽마다 내보내는 방식을 고른다. \.{\\tracingstats}가 양수이면 동기식이고, 아니면 비동기식이다. 시험할
때는 환경 변수 \.{TEXDVI}를 `\.{sync}'나 `\.{async}'로 주어 한쪽으로 못 박을 수 있다. 이를테면 \.{TRIP} 시험은 거의 늘
통계를 켜 두므로 그대로는 동기식으로만 돈다. \.{TEXDVI=async}로 돌려 보면 비동기식도 \.{TRIP}을 통과하는지 알 수 있다.

동기식으로 바꿀 때는 고루틴이 앞서 받은 쪽을 다 내보낼 때까지 기다린다. 그래야 실행하는 쪽의 변수를 본체가 이어받을 수
있다. 고루틴은 처음으로 비동기식 쪽을 내보낼 때 띄운다.

@<이 쪽을 고루틴에게 맡길지 정하라@>=
if dviMode == "async" || dviMode == "" && tracingStats() <= 0 {
	if dviPages == nil @<\.{DVI} 명령을 실행하는 고루틴을 띄우라@>
	shipAsync = true
} else {
	waitDVI(); shipAsync = false
}

@ 쪽 명령은 버퍼가 넷인 채널 |dviPages|로 넘긴다. 그러니 고루틴이 조금 밀려도 본체는 네 묶음까지 앞서 나갈 수 있다. 다 쓴
슬라이스는 채널 |dviFree|로 돌려받아 다시 쓴다. 넘겼지만 아직 다 실행하지 않은 묶음의 수는 |dviBusy|가 센다.

처음에는 쪽마다 하나씩 넘겼다. 그런데 고루틴의 일은 본체의 일보다 훨씬 가벼워서, 고루틴은 쪽 하나를 실행하고 나면 늘 잠들어
있었다. 그러면 본체는 쪽을 넘길 때마다 운영체제를 불러 고루틴을 깨워야 하는데, 그 값이 리눅스에서는 조판 시간의 몇 퍼센트나
되었다. 그래서 이제는 명령이 |dviBatch|개 넘게 쌓일 때까지 여러 쪽을 한 슬라이스에 이어 적었다가 한꺼번에 넘긴다(2026년
11월 12일). 명령의 흐름은 그대로이므로 \.{DVI} 파일은 달라지지 않고, 3911쪽짜리 문서에서 고루틴을 깨우는 횟수는 3911번에서
몇백 번으로 준다. 조판 시간은 내 기계에서 1\pct!쯤, 리눅스 컨테이너 안에서는 훨씬 많이 줄었다.

@<전역 변수@>=
var @!dviMode = os.Getenv("TEXDVI") // `\.{sync}', `\.{async}', 또는 빈 문자열
var @!dviPages chan []int32 // 고루틴에게 넘기는 쪽들
var @!dviFree chan []int32 // 다 쓴 명령 슬라이스들
var @!dviBusy sync.WaitGroup // 넘겼지만 아직 실행하지 않은 묶음들
const @!dviBatch = 1 << 16 // 명령이 이만큼 쌓이면 고루틴에게 넘긴다

@ 고루틴은 묶음을 받을 때마다 실행하고, 슬라이스를 돌려준 다음 |dviBusy|를 하나 줄인다. 채널 |dviFree|가 차 있으면 슬라이스는
그냥 버린다.

@<\.{DVI} 명령을 실행하는...@>=
{
	dviPages = make(chan []int32, 4)
	dviFree = make(chan []int32, 8)
	go func() {
		for ops := range dviPages {
			dviPrivate = true
			dviExec(ops)
			select {
			case dviFree <- ops[:0]:
			default:
			}
			dviBusy.Done()
		}
	}()
}

@ 함수 |sendPages|는 쌓인 명령을 고루틴에게 넘기고, 돌려받은 슬라이스가 있으면 그것을 새 |dviOps|로 삼는다. 함수
|waitDVI|는 넘긴 쪽을 고루틴이 모두 실행할 때까지 기다린다. 비동기식으로 쪽을 내보내다가 치명적인 오류로 여기 왔다면 아직
넘기지 않은 반쪽짜리 명령이 남아 있으므로, 그것부터 넘긴다. 기다리고 나면 실행하는 쪽의 변수는 모두 본체의 것이 된다.
|sync.WaitGroup|의 |Wait|가 끝나면 고루틴이 그 전에 쓴 값을 본체가 읽을 수 있음이 보장된다.

@<함수들@>=
func sendPages() {
	dviBusy.Add(1)
	dviPages <- dviOps
	select {
	case ops := <-dviFree:
		dviOps = ops
	default:
		dviOps = make([]int32, 0, cap(dviOps))
	}
}

func waitDVI() {
	if shipAsync && len(dviOps) > 0 {
		sendPages()
	}
	dviBusy.Wait()
	dviPrivate = false
@z

@x [34.748] l.16494
func smallFam(p pointer) quarterword  { return mem[p].qqqq.b0 } // ``작은'' 구분자의 |fam|
func setSmallFam(p pointer, v quarterword)  { mem[p].qqqq.b0 = v }
func smallChar(p pointer) quarterword { return mem[p].qqqq.b1 } // ``작은'' 구분자의 |character|
func setSmallChar(p pointer, v quarterword) { mem[p].qqqq.b1 = v }
func largeFam(p pointer) quarterword  { return mem[p].qqqq.b2 } // ``큰'' 구분자의 |fam|
func setLargeFam(p pointer, v quarterword)  { mem[p].qqqq.b2 = v }
func largeChar(p pointer) quarterword { return mem[p].qqqq.b3 } // ``큰'' 구분자의 |character|
func setLargeChar(p pointer, v quarterword) { mem[p].qqqq.b3 = v }
@y
func smallFam(p pointer) quarterword  { return mem[p&maxHalfword].qqqq().b0() } // ``작은'' 구분자의 |fam|
func setSmallFam(p pointer, v quarterword)  { mem[p&maxHalfword].qqqq().setB0(v) }
func smallChar(p pointer) quarterword { return mem[p&maxHalfword].qqqq().b1() } // ``작은'' 구분자의 |character|
func setSmallChar(p pointer, v quarterword) { mem[p&maxHalfword].qqqq().setB1(v) }
func largeFam(p pointer) quarterword  { return mem[p&maxHalfword].qqqq().b2() } // ``큰'' 구분자의 |fam|
func setLargeFam(p pointer, v quarterword)  { mem[p&maxHalfword].qqqq().setB2(v) }
func largeChar(p pointer) quarterword { return mem[p&maxHalfword].qqqq().b3() } // ``큰'' 구분자의 |character|
func setLargeChar(p pointer, v quarterword) { mem[p&maxHalfword].qqqq().setB3(v) }
@z

@x [34.750] l.16518
nullDelimiter.b0 = 0
nullDelimiter.b1 = minQuarterword
nullDelimiter.b2 = 0
nullDelimiter.b3 = minQuarterword
@y
nullDelimiter.setB0(0)
nullDelimiter.setB1(minQuarterword)
nullDelimiter.setB2(0)
nullDelimiter.setB3(minQuarterword)
@z

@x [34.751] l.16530
	mem[nucleus(p)].hh = emptyField
	mem[subscr(p)].hh = emptyField
	mem[supscr(p)].hh = emptyField
@y
	*mem[nucleus(p)].hh() = emptyField
	*mem[subscr(p)].hh() = emptyField
	*mem[supscr(p)].hh() = emptyField
@z

@x [35.778] l.17066
	r = fontInfo[extenBase[f]+remByte(q)].qqqq
@y
	r = *fontInfo[extenBase[f]+remByte(q)].qqqq()
@z

@x [36.790] l.17317
func newHlist(p pointer) int32 { return mem[nucleus(p)].sc } // 수식 목록의 번역
func setNewHlist(p pointer, v int32) { mem[nucleus(p)].sc = v }
@y
func newHlist(p pointer) int32 { return mem[nucleus(p)&maxHalfword].sc } // 수식 목록의 번역
func setNewHlist(p pointer, v int32) { mem[nucleus(p)&maxHalfword].sc = v }
@z

@x [36.806] l.17620
		curI = fontInfo[a].qqqq
		if skipByte(curI) > stopFlag {
			a = ligKernRestart(curF, curI)
			curI = fontInfo[a].qqqq
@y
		curI = *fontInfo[a].qqqq()
		if skipByte(curI) > stopFlag {
			a = ligKernRestart(curF, curI)
			curI = *fontInfo[a].qqqq()
@z

@x [36.806] l.17636
			curI = fontInfo[a].qqqq
@y
			curI = *fontInfo[a].qqqq()
@z

@x [36.807] l.17650
	mem[supscr(q)].hh = emptyField
	mem[subscr(q)].hh = emptyField
@y
	*mem[supscr(q)].hh() = emptyField
	*mem[subscr(q)].hh() = emptyField
@z

@x [36.817] l.17896
				curI = fontInfo[a].qqqq
				if skipByte(curI) > stopFlag {
					a = ligKernRestart(curF, curI)
					curI = fontInfo[a].qqqq
@y
				curI = *fontInfo[a].qqqq()
				if skipByte(curI) > stopFlag {
					a = ligKernRestart(curF, curI)
					curI = *fontInfo[a].qqqq()
@z

@x [36.817] l.17907
					curI = fontInfo[a].qqqq
@y
					curI = *fontInfo[a].qqqq()
@z

@x [37.835] l.18366
func uPart(p pointer) int32 { return mem[p+heightOffset].sc } // \<u_j> 토큰 목록을 가리키는 포인터
func setUPart(p pointer, v int32) { mem[p+heightOffset].sc = v }
func vPart(p pointer) int32 { return mem[p+depthOffset].sc } // \<v_j> 토큰 목록을 가리키는 포인터
func setVPart(p pointer, v int32) { mem[p+depthOffset].sc = v }
@y
func uPart(p pointer) int32 { return mem[(p+heightOffset)&maxHalfword].sc } // \<u_j> 토큰 목록을 가리키는 포인터
func setUPart(p pointer, v int32) { mem[(p+heightOffset)&maxHalfword].sc = v }
func vPart(p pointer) int32 { return mem[(p+depthOffset)&maxHalfword].sc } // \<v_j> 토큰 목록을 가리키는 포인터
func setVPart(p pointer, v int32) { mem[(p+depthOffset)&maxHalfword].sc = v }
@z

@x [38.888] l.19359
func totalDemerits(p pointer) int32 { return mem[p+2].sc } // \TeX이 최소로 만드는 양
func setTotalDemerits(p pointer, v int32) { mem[p+2].sc = v }
@y
func totalDemerits(p pointer) int32 { return mem[(p+2)&maxHalfword].sc } // \TeX이 최소로 만드는 양
func setTotalDemerits(p pointer, v int32) { mem[(p+2)&maxHalfword].sc = v }
@z

@x [41.982] l.21118
	if k == nonAddress { goto done } else { q = fontInfo[k].qqqq }
@y
	if k == nonAddress { goto done } else { q = *fontInfo[k].qqqq() }
@z

@x [41.982] l.21124
	k = ligKernStart(hf, q); q = fontInfo[k].qqqq
	if skipByte(q) > stopFlag {
		k = ligKernRestart(hf, q); q = fontInfo[k].qqqq
@y
	k = ligKernStart(hf, q); q = *fontInfo[k].qqqq()
	if skipByte(q) > stopFlag {
		k = ligKernRestart(hf, q); q = *fontInfo[k].qqqq()
@z

@x [41.982] l.21138
	k = k + qo(skipByte(q)) + 1; q = fontInfo[k].qqqq
@y
	k = k + qo(skipByte(q)) + 1; q = *fontInfo[k].qqqq()
@z

@x [42.997] l.21444
func trieChar(p triePointer) quarterword { return trie[p].b1 } // 이 트라이 자리에서 맞춘 문자
func setTrieChar(p triePointer, v quarterword) { trie[p].b1 = v }
func trieOp(p triePointer) quarterword { return trie[p].b0 } // 이 트라이 자리의 하이픈 넣기 프로그램
func setTrieOp(p triePointer, v quarterword) { trie[p].b0 = v }
@y
func trieChar(p triePointer) quarterword { return trie[p].b1() } // 이 트라이 자리에서 맞춘 문자
func setTrieChar(p triePointer, v quarterword) { trie[p].setB1(v) }
func trieOp(p triePointer) quarterword { return trie[p].b0() } // 이 트라이 자리의 하이픈 넣기 프로그램
func setTrieOp(p triePointer, v quarterword) { trie[p].setB0(v) }
@z

@x [43.1035] l.22055
h.rh = 0; h.b0 = minQuarterword; h.b1 = minQuarterword // |trieLink=0|, |trieOp=minQuarterword|, |trieChar=qi(0)|
@y
h.rh = 0; h.setB0(minQuarterword); h.setB1(minQuarterword) // |trieLink=0|, |trieOp=minQuarterword|, |trieChar=qi(0)|
@z

@x [46.1124] l.23816
mainK = ligKernStart(mainF, mainI); mainJ = fontInfo[mainK].qqqq
@y
mainK = ligKernStart(mainF, mainI); mainJ = *fontInfo[mainK].qqqq()
@z

@x [46.1124] l.23822
	mainJ = fontInfo[mainK].qqqq
@y
	mainJ = *fontInfo[mainK].qqqq()
@z

@x [48.1254] l.25795
	mem[nucleus(tail)].hh = emptyField
	mem[subscr(tail)].hh = emptyField
	mem[supscr(tail)].hh = emptyField
@y
	*mem[nucleus(tail)].hh() = emptyField
	*mem[subscr(tail)].hh() = emptyField
	*mem[supscr(tail)].hh() = emptyField
@z

@x [48.1256] l.25811
	mem[nucleus(tail)].hh = emptyField
	mem[subscr(tail)].hh = emptyField
	mem[supscr(tail)].hh = emptyField
@y
	*mem[nucleus(tail)].hh() = emptyField
	*mem[subscr(tail)].hh() = emptyField
	*mem[supscr(tail)].hh() = emptyField
@z

@x [48.1273] l.26001
		mem[denominator(incompleatNoad())].hh = emptyField
		mem[leftDelimiter(incompleatNoad())].qqqq = nullDelimiter
		mem[rightDelimiter(incompleatNoad())].qqqq = nullDelimiter
@y
		*mem[denominator(incompleatNoad())].hh() = emptyField
		*mem[leftDelimiter(incompleatNoad())].qqqq() = nullDelimiter
		*mem[rightDelimiter(incompleatNoad())].qqqq() = nullDelimiter
@z

@x [48.1278] l.26081
				mem[saved(0)].hh = mem[nucleus(p)].hh
@y
				*mem[saved(0)].hh() = *mem[nucleus(p)].hh()
@z

@x [50.1400] l.27773
func dumpHh(h twoHalves) { fmtFile.buf = memoryWord{hh: h}; wPut(&fmtFile) }
func dumpQqqq(q fourQuarters) { fmtFile.buf = memoryWord{qqqq: q}; wPut(&fmtFile) }

@ 워드 파일의 기본 연산은 둘이다. 현재 원소 |f.buf|를 파일에 쓰는 |wPut|과, 다음 원소를 |f.buf|에 읽어 오는 |wGet|이다. 형 |memoryWord|는
필드가 따로따로인 구조체이므로(\secref{memory-word}), 한 워드를 쓸 때 모든 필드를 차례로 쓴다. 32비트 정수 아홉 개와 64비트 부동 소수점
수 하나, 모두 44바이트다. 바이트 순서는 리틀 엔디언으로 정했다. 포맷 파일이 다 그렇듯이, 이 형식의 파일은 이 프로그램으로 만든
\TeX끼리만 주고받을 수 있다.
@y
func dumpHh(h twoHalves) { *fmtFile.buf.hh() = h; wPut(&fmtFile) }
func dumpQqqq(q fourQuarters) { fmtFile.buf = memoryWord{}; *fmtFile.buf.qqqq() = q; wPut(&fmtFile) }

@ 워드 파일의 기본 연산은 둘이다. 현재 원소 |f.buf|를 파일에 쓰는 |wPut|과, 다음 원소를 |f.buf|에 읽어 오는 |wGet|이다. 워드는
변형들을 겹쳐 놓은 8바이트이므로(\secref{memory-word}), 그 8바이트를 메모리에 놓인 그대로 쓰고 읽는다. 그래서 바이트 순서는 이
프로그램이 도는 기계를 따른다. 포맷 파일이 다 그렇듯이, 이 형식의 파일은 이 프로그램으로 만든 \TeX끼리만 주고받을 수 있다.
워드를 하나하나 여러 필드로 풀어 44바이트씩 쓰던 예전 형식보다 포맷 파일이 5분의 1 남짓으로 줄었다.
@z

@x [50.1401] l.27784
	var b [44]byte
	var g = math.Float64bits(f.buf.gr)
	var v = [11]uint32{uint32(f.buf.sc), uint32(g), uint32(g >> 32),
		uint32(f.buf.hh.rh), uint32(f.buf.hh.lh), uint32(f.buf.hh.b0), uint32(f.buf.hh.b1),
		uint32(f.buf.qqqq.b0), uint32(f.buf.qqqq.b1), uint32(f.buf.qqqq.b2), uint32(f.buf.qqqq.b3)}
	for i, x := range v {
		b[4*i], b[4*i+1], b[4*i+2], b[4*i+3] = byte(x), byte(x>>8), byte(x>>16), byte(x>>24)
	}
	f.w.Write(b[:])
@y
	f.w.Write((*[8]byte)(unsafe.Pointer(&f.buf))[:])
@z

@x [50.1401] l.27796
	var b [44]byte
	var v [11]uint32
	if _, err := io.ReadFull(f.r, b[:]); err != nil {
		f.atEOF = true; return
	}
	for i := range v {
		v[i] = uint32(b[4*i]) | uint32(b[4*i+1])<<8 | uint32(b[4*i+2])<<16 | uint32(b[4*i+3])<<24
	}
	f.buf.sc = int32(v[0]); f.buf.gr = math.Float64frombits(uint64(v[1]) | uint64(v[2])<<32)
	f.buf.hh = twoHalves{rh: int32(v[3]), lh: int32(v[4]), b0: int32(v[5]), b1: int32(v[6])}
	f.buf.qqqq = fourQuarters{int32(v[7]), int32(v[8]), int32(v[9]), int32(v[10])}
@y
	if _, err := io.ReadFull(f.r, (*[8]byte)(unsafe.Pointer(&f.buf))[:]); err != nil {
		f.atEOF = true
	}
@z

@x [50.1402] l.27820
func undumpHh() twoHalves { wGet(&fmtFile); return fmtFile.buf.hh }
func undumpQqqq() fourQuarters { wGet(&fmtFile); return fmtFile.buf.qqqq }
@y
func undumpHh() twoHalves { wGet(&fmtFile); return *fmtFile.buf.hh() }
func undumpQqqq() fourQuarters { wGet(&fmtFile); return *fmtFile.buf.qqqq() }
@z

@x [50.1406] l.27906
	w.b0 = qi(so(strPool[k])); w.b1 = qi(so(strPool[k+1]))
	w.b2 = qi(so(strPool[k+2])); w.b3 = qi(so(strPool[k+3]))
@y
	w.setB0(qi(so(strPool[k]))); w.setB1(qi(so(strPool[k+1])))
	w.setB2(qi(so(strPool[k+2]))); w.setB3(qi(so(strPool[k+3])))
@z

@x [50.1408] l.27931
	strPool[k] = si(qo(w.b0)); strPool[k+1] = si(qo(w.b1))
	strPool[k+2] = si(qo(w.b2)); strPool[k+3] = si(qo(w.b3))
@y
	strPool[k] = si(qo(w.b0())); strPool[k+1] = si(qo(w.b1()))
	strPool[k+2] = si(qo(w.b2())); strPool[k+3] = si(qo(w.b3()))
@z

@x [51.1434] l.28458
var @!readyAlready int32 // 경제를 위해 순수를 희생한다

@y
var @!readyAlready int32 // 경제를 위해 순수를 희생한다

@ 환경 변수 \.{TEXCPUPROFILE}에 파일 이름을 주면, \TeX은 그 파일에 \GO/의 CPU 프로파일을 남긴다. 원본에는 없는,
이 프로그램을 빠르게 하면서 덧댄 장치다(\secref{go-native}). 프로파일로는 시간이 어디에 드는지 알아볼 수 있고, \GO/ 컴파일러의 프로파일 기반
최적화(PGO)도 할 수 있다. 패키지 디렉터리에 프로파일을 \.{default.pgo}라는 이름으로 두면 \.{go build}가 저절로 그것을 읽어,
자주 지나는 길을 더 과감하게 인라인하는 따위로 코드를 다듬는다. 그 파일은 \.{make pgo}가 긴 문서를 조판하며 만든다.
다만 저장소의 맨 위에 \.{default.pgo}로 두면 원본을 충실히 옮긴 판의 빌드에도 걸리므로, 저장소에는 \.{go-native.pgo}로
두고 이 판을 뽑아 빌드하는 디렉터리 \.{build/native}에 \.{default.pgo}로 복사한다.

프로파일을 멈추는 함수는 |main|이 맨 처음에 미루어 두므로 맨 나중에 불린다. 그래서 |endOfTEX|로 끝나든 |finalEnd|로 끝나든
마지막 순간까지 프로파일에 들어간다.

@<CPU 프로파일을 원하면 뜨기 시작하라@>=
if name := os.Getenv("TEXCPUPROFILE"); name != "" {
	if f, err := os.Create(name); err == nil && pprof.StartCPUProfile(f) == nil {
		defer pprof.StopCPUProfile()
	}
}

@z

@x [51.1435] l.28471
func main() { // |startHere|
@y
func main() { // |startHere|
	@<CPU 프로파일을 원하면 뜨기 시작하라@>
@z

@x [51.1435] l.28474
	@<인터럽트 신호를 받으면...@>
@y
	@<인터럽트 신호를 받으면...@>
	@<파일 색인을 만들 고루틴을 띄우라@>
@z

@x [51.1435] l.28487
	if iniVersion {
		if !getStringsStarted() {
			goto finalEnd
		}
		initPrim() // 원시 명령마다 |primitive|를 부른다
		initStrPtr = strPtr; initPoolPtr = poolPtr; fixDateAndTime()
	}
@y
	@<\.{INITEX}라면 문자열 풀을 채우고 원시 명령들을 넣으라@>
@z

@x [51.1435] l.28504
	@<터미널의 마지막 줄을 끝내고 출력 버퍼를 비우라@>
@y
	@<터미널의 마지막 줄을 끝내고 출력 버퍼를 비우라@>
}

@ \.{INITEX}는 초기화에 이어 문자열 풀을 채우고, 원시 명령을 모두 해시 테이블에 넣는다. 그때까지
쓴 문자열의 수와 풀의 길이는 |initStrPtr|와 |initPoolPtr|에 기억해 둔다.

@<\.{INITEX}라면 문자열 풀을...@>=
if iniVersion {
	if !getStringsStarted() {
		goto finalEnd
	}
	initPrim() // 원시 명령마다 |primitive|를 부른다
	initStrPtr = strPtr; initPoolPtr = poolPtr; fixDateAndTime()
@z

@x [53.1479] l.29079
목록을 문자열로 바꾸어 \.{DVI} 파일의 |xxx1|이나 |xxx4| 명령에 담는다. 문자열은 쓰고 나면 바로 지운다.
@y
목록을 문자열로 바꾸어 \.{DVI} 파일의 |xxx1|이나 |xxx4| 명령에 담는다. 이 판에서는 그 바이트들을 명령 |opSpecial|에 실어
보낸다(\secref{dvi-ops}). 문자열은 쓰고 나면 바로 지운다.
@z

@x [53.1479] l.29090
	if curLength() < 256 {
		dviOut(xxx1); dviOut(curLength())
	} else {
		dviOut(xxx4); dviFour(curLength())
	}
	for k = strStart[strPtr]; k <= poolPtr-1; k++ {
		dviOut(so(strPool[k]))
	}
@y
	dviOps = append(dviOps, opSpecial, curLength())
	for k = strStart[strPtr]; k <= poolPtr-1; k++ {
		dviOps = append(dviOps, so(strPool[k]))
	}
	flushOps()
@z
