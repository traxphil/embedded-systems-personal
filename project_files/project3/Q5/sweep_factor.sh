#!/usr/bin/env bash
# Usage: ./sweep_factor.sh 1 2 4 8 16 32   (dft.cpp needs "#define F <n>")
set -o pipefail
grep -qE "^\s*#define\s+F\s+[0-9]+" dft.cpp || { echo "no '#define F <n>' in dft.cpp" >&2; exit 1; }
cp dft.cpp dft.cpp.orig; trap 'mv -f dft.cpp.orig dft.cpp' EXIT
mkdir -p reports
for f in "$@"; do
  sed -i -E "s/^(\s*#define\s+F\s+)[0-9]+/\1$f/" dft.cpp                      # set the macro
  sed -i -E "/ARRAY_PARTITION/I s/(factor=)[A-Za-z0-9_]+/\1$f/I" dft.cpp      # also hard-code it in the pragmas
  echo "=== F=$f ==="; grep -E "^\s*#define\s+F\s" dft.cpp; grep -ci "ARRAY_PARTITION.*factor=$f" dft.cpp
  make clean && make test || { echo "F=$f: make test failed" >&2; cat dft_test.log 2>/dev/null; continue; }
  cat dft_test.log; cp dft_test.log "reports/dft_test_$f.log"
  make report 2>&1 | tee "reports/hls_$f.log" || { echo "F=$f: make report failed" >&2; continue; }
  cp "$(find . -name dft_csynth.rpt -not -path './reports/*' | head -1)" "reports/dft_csynth_$f.rpt"
  echo "--- F=$f achieved II ---"; grep "Final II" "reports/hls_$f.log"
  [ "$f" -gt 1 ] && ! grep -q "array_partition" "reports/hls_$f.log" && echo "WARNING: F=$f but no array_partition applied" >&2
done
