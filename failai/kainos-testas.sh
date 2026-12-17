#!/usr/bin/env bash

PAVYKO=0
KLAIDA=0

GAUTA=$(./kaina.sh 0)
if [[ "$GAUTA" == "0" ]]; then
	echo "✅ 0: $GAUTA"
	PAVYKO=$((PAVYKO +1))
else
	echo "❌  : laukta 0, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 2)
if [[ "$GAUTA" == "2" ]]; then
	echo "✅ 2: $GAUTA"
	PAVYKO=$((PAVYKO + 1))
else
	echo "❌  2: laukta 2, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 5)
if [[ "$GAUTA" == "5" ]]; then
	echo "✅ 5: $GAUTA"
	PAVYKO=$((PAVYKO + 1))
else
	echo "❌  5: laukta 5, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

KODAS=0
./kaina.sh 2>/dev/null || KODAS=$?

if [[ $KODAS -eq 2 ]]; then
	echo "✅ Be arguemento: kodas $KODAS"
else
	echo "❌ Be argumento: laukta 2, gauta $KODAS"
	KLAIDA=$((KLAIDA + 1))
fi


if [[ $KLAIDA -eq 0 ]]; then
	echo "Kainos patikros pavyko. $PAVYKO is $((PAVYKO + KLAIDA))"
	exit 0
else 
	exit 1
fi

[[ $KLAIDA -eq 0 ]]
