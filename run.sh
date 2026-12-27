#!/usr/bin/env bash
# Lanza PrimeToolX Linux usando el Python del entorno virtual del proyecto.
set -e
cd "$(dirname "$0")"

if [ ! -x ./.venv/bin/python ]; then
    echo "No se encontró el entorno virtual (.venv)." >&2
    echo "Ejecuta primero:  ./scripts/setup.sh" >&2
    exit 1
fi

exec ./.venv/bin/python main.py "$@"
