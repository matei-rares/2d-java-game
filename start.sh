#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
project_dir="$(pwd -P)"
sqlite_jar="${SQLITE_JDBC_JAR:-$project_dir/lib/sqlite-jdbc-3.8.11.2.jar}"

for command in java javac; do
    if ! command -v "$command" >/dev/null 2>&1; then
        echo "Eroare: $command nu este disponibil. Instaleaza un JDK." >&2
        exit 1
    fi
done
if [[ ! -f "$sqlite_jar" ]]; then
    echo "Eroare: driverul SQLite JDBC nu a fost gasit: $sqlite_jar" >&2
    echo "Consulta README.md pentru instalare." >&2
    exit 1
fi

mkdir -p .build/classes
javac -encoding UTF-8 -sourcepath src -d .build/classes src/Main.java
exec java "-D2dJavaGame.project=$project_dir" -cp ".build/classes:res:$sqlite_jar" Main
