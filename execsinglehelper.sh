#!/bin/bash

STORM_EXECUTABLE="$HOME/git/storm-master/build/bin/storm"
BENCHMARK_DIR="models"
MODEL="$1"
QUERY="$2"
METHOD="$3"
PYTHONCHECK="$4"

"$STORM_EXECUTABLE" \
  --prism "$BENCHMARK_DIR/$MODEL.prism" \
  --prop "$BENCHMARK_DIR/$MODEL.props" \
  "$QUERY" \
  --lra:nondetmethod "$METHOD"
  #--exact

if (( "$PYTHONCHECK" )); then
  python3 check-cert.py certificates
fi
