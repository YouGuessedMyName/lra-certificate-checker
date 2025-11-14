#!/bin/bash

METHOD="$1"
PYTHONCHECK="$2"
TIMING="$3"

TIMEOUT=300

if [ $# -lt 3 ]; then
  echo "Usage: $0 <method> <pythoncheck> <timing>"
  exit 1
fi

for model in "virus/virus2" "virus/virus3" "phil/phil3" "phil/phil4" "csnfail/csnfail3"  "csnfail/csnfail4" "csnfail/csnfail5"  "sensors/sensors3" "sensors/sensors4"
do
  for query in "one"
  do
    echo $model $query $METHOD $PYTHONCHECK $TIMING
    timeout --verbose $TIMEOUT ./execsingle.sh $model $query $METHOD $PYTHONCHECK $TIMING
    rm -r certificates
  done
done
