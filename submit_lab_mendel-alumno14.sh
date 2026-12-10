#!/bin/bash
#
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno14/lab3/lab-git
#SBATCH -J lab3-cutfiles
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=1

for fichero in Sample*.fastq
do
    ./file-cut.sh "$fichero" &
done
wait
