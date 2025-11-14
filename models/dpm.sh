#!/bin/bash

STORM_EXECUTABLE=~/git/storm-master/build/bin/storm
BENCHMARK_DIR=models
MODEL=dpm/dpm

$STORM_EXECUTABLE --jani $BENCHMARK_DIR/$MODEL.jani --janiproperty SmaxQueuesFull,SmaxPower --propsasmulti --constants N=1,C=1,TIME_BOUND=1 --lra:nondetmethod vi --exact 
$STORM_EXECUTABLE --jani $BENCHMARK_DIR/$MODEL.jani --janiproperty SmaxQueuesFull,SmaxPower --propsasmulti --constants N=1,C=1,TIME_BOUND=1 --lra:nondetmethod pi --exact
read -p "Press enter to continue"
clear
