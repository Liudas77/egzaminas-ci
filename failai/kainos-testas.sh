#!/usr/bin/env bash

PAVYKO=0
KLAIDA=0

GAUTA=$(./kaina.sh 0)
if [[ "$GAUTA" == "0" ]]; then
    echo "✅ 0: $GAUTA"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ 0: laukta 0, gauta $GAUTA"
    KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 30)
if [[ "$GAUTA" == "0" ]]; then
    echo "✅ 30: $GAUTA"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ 30: laukta 0, gauta $GAUTA"
    KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 31)
if [[ "$GAUTA" == "2" ]]; then
    echo "✅ 31: $GAUTA"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ 31: laukta 2, gauta $GAUTA"
    KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 120)
if [[ "$GAUTA" == "2" ]]; then
    echo "✅ 120: $GAUTA"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ 120: laukta 2, gauta $GAUTA"
    KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 121)
if [[ "$GAUTA" == "5" ]]; then
    echo "✅ 121: $GAUTA"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ 121: laukta 5, gauta $GAUTA"
    KLAIDA=$((KLAIDA + 1))
fi

KODAS=0
./kaina.sh 2>/dev/null || KODAS=$?

if [[ $KODAS -eq 2 ]]; then
    echo "✅ Be argumento: kodas $KODAS"
    PAVYKO=$((PAVYKO + 1))
else
    echo "❌ Be argumento: laukta 2, gauta $KODAS"
    KLAIDA=$((KLAIDA + 1))
fi

if [[ $KLAIDA -eq 0 ]]; then
    echo "Kainos patikros pavyko"
    exit 0
else
    exit 1
fi

