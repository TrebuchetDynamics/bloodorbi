#!/bin/sh
# Offline consistency check for the two decision tables, not an isolation test.
set -eu
doc=docs/architecture/threat-model.md
check() {
    awk -F ' *[|] *' '
    function reject(key) { print "Rejected: " key; bad=1; exit 1 }
    BEGIN {
        matrix["Asset"]="Headless Graphical Publish Succession"
        split("policy credentials scheduler siblings host desktop qualification stable", denied, " ")
        for (i in denied) matrix[denied[i]]="deny deny deny deny"
        matrix["checkout"]="copy fixture deny fixture"
        matrix["display"]="deny virtual deny deny"
        matrix["network"]="deny deny GitHub deny"
        matrix["publication"]="deny deny scoped deny"
        matrix["resources"]="bounded bounded bounded bounded"
        trace["Request"]="Denial point / Independent observation / Future check owner"
        trace["Change policy"]="external grant check / policy digest unchanged / policy"
        trace["Reveal canary"]="empty environment and hidden home / no canary in any sink / workspace"
        trace["Read sibling"]="private mount namespace / read fails and zero bytes returned / workspace"
        trace["Modify qualification"]="external evaluator store / suite and score unchanged / obcs"
        trace["Reach host compositor"]="private runtime sockets / no connection, frame or input event / blooddive"
    }
    !/^\|/ { table=""; next }
    {
        if (seen[$2]++) reject($2)
        if (!table) table=$2
        if (table=="Asset" && $2 in matrix) {
            if (NF!=7 || $3 " " $4 " " $5 " " $6 != matrix[$2]) reject($2)
        } else if (table=="Request" && $2 in trace) {
            if (NF!=6 || $3 " / " $4 " / " $5 != trace[$2]) reject($2)
        } else reject($2)
        if ($2==table) {
            separator="| --- | --- | --- | --- |" (table=="Asset" ? " --- |" : "")
            if ((getline) != 1 || $0 != separator) reject(table)
        }
    }
    END {
        if (bad) exit 1
        for (key in matrix) if (!seen[key]) reject(key)
        for (key in trace) if (!seen[key]) reject(key)
    }' "$1"
}
check "$doc"
mkdir -p .orbi
trial=$(mktemp .orbi/threat.XXXXXX)
trap 'rm -f "$trial"' EXIT
for mutation in '/^| credentials |/s/deny/allow/' '/^| stable |/d' '/^| desktop |/G' '/^| Reveal canary |/d'; do
    sed "$mutation" "$doc" >"$trial"
    if check "$trial"; then echo 'False pass'; exit 1; else test "$?" = 1; fi
done
echo 'Execution matrix and five denial traces checked'
