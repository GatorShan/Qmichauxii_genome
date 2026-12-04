#!/bin/bash

module purge
module load conda

conda activate cafeplotter

INPUT=/blue/soltis/shan158538/quercus_genome/09-cafe/04_plotting/run_5
OUTPUT=./cafeplotter_output

cafeplotter -i ${INPUT} -o ${OUTPUT}

