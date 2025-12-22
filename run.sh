#! /bin/bash
#SBATCH -J PL2CL_Dp
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 4
#SBATCH -p carlos
#SBATCH --mem=100G
#SBATCH --time=100:00:00
#SBATCH --export=ALL
#SBATCH -o ./slurm_logs/slurm-%J.out
#SBATCH -e ./slurm_logs/slurm-%J.err

unset $pref
if [ ! -z "${SLURM_JOB_ID}" ]; then
    echo "Running on compute node"
    pref='srun'
    mkdir -p slurm_logs
fi

####### PREPARE ENV #######
# To load known modules on NanoHPC
if [[ $(hostname) == TUEINAN-LOGIN1.nano.cit.tum.de ]]; then
    echo "Running on NanoHPC"
    module purge
    module load spack_25Q2
    module load python/3.10
fi 
if [ ! -d ".venv" ]; then
    echo "Setting up virtual environment..."
    python -m venv .venv
    source .venv/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
else
    source .venv/bin/activate
fi
########################################

# $pref python add_mf.py
$pref python many_descriptors.py