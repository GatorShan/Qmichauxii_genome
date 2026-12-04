#!/bin/bash
#SBATCH --job-name=orthofinder_v1
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=shan158538@ufl.edu
#SBATCH --constraint=turin
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=16
#SBATCH --nodes=1
#SBATCH --mem=16gb
#SBATCH --qos=soltis

pwd; hostname; date

module purge
module load orthofinder/2.5.5

IN=${SLURM_SUBMIT_DIR}/input
OUT=${SLURM_SUBMIT_DIR}/orthofinder_output

# -t number of parallel sequence search threads
# -a number of parallel orthofinder analysis threads

orthofinder -t 16 -a 2 -o ${OUT} -f ${IN}

date
