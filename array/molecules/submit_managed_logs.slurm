#!/bin/bash

#SBATCH --job-name=test
#SBATCH --time=00:10:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --partition=small
#SBATCH --output=logs/%x-%A_%a.out
#SBATCH --array=1-6

# make subdirector log before you run this script
# use output=logs/%x-%A.out to obtain one cummulative log file
# use output=logs/%x-%j.out to get serate logs with unique job IDs
# use output=logs/%x-%A_%a.out to get logs with array job ID and index no.

ml Python

#change working directory to submit dir
cd $SLURM_SUBMIT_DIR
mkdir $SLURM_ARRAY_TASK_ID
#pick the right input file using $SLURM_ARRAY_TASK_ID
INFILE=$(ls -1 *pdb | head -n $SLURM_ARRAY_TASK_ID | tail -n 1)

#run python script
python stats.py $INFILE $SLURM_ARRAY_TASK_ID/${INFILE}.out

#sanity check - log the command in the SLURM log file
echo "./stats.py $INFILE $SLURM_ARRAY_TASK_ID/${INFILE}.out"

