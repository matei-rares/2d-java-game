#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
project_dir="$(pwd -P)"
found=0

for cmdline in /proc/[0-9]*/cmdline; do
    [[ -r "$cmdline" ]] || continue
    args=()
    mapfile -d '' -t args < "$cmdline" || continue
    [[ "${args[0]-}" == */java || "${args[0]-}" == "java" ]] || continue
    marker=0
    main=0
    for arg in "${args[@]}"; do
        [[ "$arg" == "-D2dJavaGame.project=$project_dir" ]] && marker=1
        [[ "$arg" == "Main" ]] && main=1
    done
    if (( marker && main )); then
        pid="${cmdline#/proc/}"
        pid="${pid%/cmdline}"
        if kill "$pid"; then
            echo "Semnal de oprire trimis jocului (PID $pid)."
            found=1
        else
            echo "Eroare: jocul cu PID $pid nu a putut fi oprit." >&2
            exit 1
        fi
    fi
done
if (( ! found )); then
    echo "Nu exista niciun joc pornit cu start.sh din acest proiect."
fi
