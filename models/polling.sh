#!/bin/bash

STORM_EXECUTABLE=~/git/storm-master/build/bin/storm
BENCHMARK_DIR=models
MODEL=polling/polling

$STORM_EXECUTABLE --prism $BENCHMARK_DIR/$MODEL.prism --prop $BENCHMARK_DIR/$MODEL.props pareto --lra:nondetmethod vi --exact --constants N=3,Q=3,TIME_BOUND=1
$STORM_EXECUTABLE --prism $BENCHMARK_DIR/$MODEL.prism --prop $BENCHMARK_DIR/$MODEL.props pareto --lra:nondetmethod pi --exact --constants N=3,Q=3,TIME_BOUND=1
read -p "Press enter to continue"
clear
