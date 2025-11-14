#!/bin/bash

MODEL="$1"
QUERY="$2"
METHOD="$3"
PYTHONCHECK="$4"
TIMING="$5"

if [ $# -lt 5 ]; then
  echo "Usage: $0 <model> <query> <method> <pythoncheck> <timing>"
  exit 1
fi

if (( $TIMING )); then
  /usr/bin/time -f '%e' bash -c '"$@" > /dev/null 2>&1' _ ./execsinglehelper.sh $MODEL $QUERY $METHOD $PYTHONCHECK
else
  ./execsinglehelper.sh $MODEL $QUERY $METHOD $PYTHONCHECK
fi


