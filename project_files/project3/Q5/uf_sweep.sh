#!/usr/bin/env bash
# Usage: ./sweep_uf.sh 1 2 4 8 16 32   (dft.cpp needs "#define UF <n>")
set -o pipefail
grep -qE "^\s*#define\s+UF\s+[0-9]+" dft.cpp || { echo "no '#define UF <n>' in dft.cpp" >&2; exit 1; }
cp dft.cpp dft.cpp.orig; trap 'mv -f dft.cpp.orig dft.cpp' EXIT
mkdir -p reports_uf
for f in "$@"; do
  sed -i -E "s/^(\s*#define\s+UF\s+)[0-9]+/\1$f/" dft.cpp                  # set the macro
  sed -i -E "/HLS\s+UNROLL/I s/(factor=)[A-Za-z0-9_]+/\1$f/I" dft.cpp      # also hard-code it in the UNROLL pragmas
  echo "=== UF=$f ==="; grep -E "^\s*#define\s+UF\s" dft.cpp; grep -iE "HLS\s+UNROLL" dft.cpp
  make clean && make test || { echo "UF=$f: make test failed" >&2; cat dft_test.log 2>/dev/null; continue; }
  cat dft_test.log; cp dft_test.log "reports_uf/dft_test_$f.log"
  make report 2>&1 | tee "reports_uf/hls_$f.log" || { echo "UF=$f: make report failed" >&2; continue; }
  cp "$(find . -name dft_csynth.rpt -not -path './reports_uf/*' | head -1)" "reports_uf/dft_csynth_$f.rpt"
  echo "--- UF=$f achieved II ---"; grep "Final II" "reports_uf/hls_$f.log"
  [ "$f" -gt 1 ] && ! grep -qi "unrolling loop" "reports_uf/hls_$f.log" && echo "WARNING: UF=$f but no unrolling reported" >&2
done
