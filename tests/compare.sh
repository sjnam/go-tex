#!/bin/sh
# plain TeX 문서 하나를 이 번역의 TeX과 진짜 TeX(TeX Live의 tex)으로 조판해서
# 두 DVI를 DVItype으로 비교한다. DVI 머리의 날짜 주석은 빼고 비교한다.
#
#   tests/compare.sh story          (kpsewhich로 찾을 수 있는 문서 이름)
#   tests/compare.sh -n story       go-native 판(build/native/tex)으로 조판한다
#
# 필요한 것: build/tex (make build) 또는 build/native/tex (make native), TeX Live의 tex, dvitype
set -e

TOP=$(cd "$(dirname "$0")/.." && pwd)
TEX=$TOP/build/tex
WORK=$TOP/build/compare
if [ "$1" = "-n" ]; then
  TEX=$TOP/build/native/tex; WORK=$TOP/build/native/compare; shift
fi
DOC=${1:-story}
OURS=$WORK/ours
REAL=$WORK/real
rm -rf "$OURS" "$REAL"; mkdir -p "$OURS" "$REAL"

# 각자 plain 포맷을 만든다
(cd "$OURS" && "$TEX" -ini plain '\dump' </dev/null >/dev/null 2>&1)
(cd "$REAL" && tex -ini plain '\dump' </dev/null >/dev/null 2>&1)

# 같은 문서를 조판한다
(cd "$OURS" && "$TEX" '&plain' "$DOC" '\end' </dev/null >/dev/null 2>&1) || true
(cd "$REAL" && tex '&./plain' "$DOC" '\end' </dev/null >/dev/null 2>&1) || true

dvitype "$OURS/$DOC.dvi" | grep -v "TeX output" | sed 1d > "$OURS/$DOC.typ"
dvitype "$REAL/$DOC.dvi" | grep -v "TeX output" | sed 1d > "$REAL/$DOC.typ"

if diff "$REAL/$DOC.typ" "$OURS/$DOC.typ" >/dev/null; then
  echo "$DOC: DVI가 같다 (날짜 주석 빼고)"
else
  echo "$DOC: DVI가 다르다"
  diff "$REAL/$DOC.typ" "$OURS/$DOC.typ" | head -40
  exit 1
fi
