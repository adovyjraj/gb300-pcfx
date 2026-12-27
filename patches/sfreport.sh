#!/bin/bash
# usage: sfreport.sh <objdump> <c++filt> <dir>
OD="$1"; CF="$2"; D="$3"
find "$D" -name '*.o' | sort | while read -r o; do
  "$OD" -dr "$o" 2>/dev/null | awk -v obj="$o" '
    /^[0-9a-f]+ <.*>:$/ { fn=$2; gsub(/[<>:]/,"",fn) }
    /R_MIPS_26[ \t]+__[a-z]+(sf|df)[0-9a-z]*/ { c[fn]++ }
    END { for (f in c) print c[f], obj, f }'
done | sort -rn | head -60 | while read -r n obj fn; do echo "$n  $obj  $(echo "$fn" | "$CF")"; done
