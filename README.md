# TDP-43 and transposable element analyses

This repository is a working collection of scripts and notebooks for studying
TDP-43, transposable elements (TEs), cryptic RNA processing, and dsRNA-related
analyses. It brings together work from several datasets and experiments, so it
isn't one pipeline that you can run from start to finish with a single command.

## Project areas

- **`crypte-majiq-synapse/`** : MAJIQ/VOILA analysis of the Liu cohort, crypTE
  exon calls, Synapse-backed file transfer, TE-count notebooks, and
  cross-modal TDP-43 plots. The main MAJIQ entry point is
  `run_liu_majiq_crypte_workflow.sh`.
- **`dsrna-dsrip-te-rnaseq/`** : repeat quantification, dsRNA editing and
  overlap analyses, dsRIP differential expression, SPRINT, and TE/ISG
  comparisons. Rediscovered-repeat analyses are in `rediscover-te-dsrna/`.
- **`hpc-pipeline-jobs/`** - - cluster job scripts for FASTQ conversion,
  trimming, Salmon, reference indexing, and nf-core RNA-seq.
- **`tbk1-kd-rnaseq/`** : TBK1 knockdown differential-expression analysis.
- **`tdp43-cryptic-transcript-prediction/`** :- ROSMAP analysis of TDP-43-related
  cryptic-transcript predictions.

The top level also has a few standalone alignment, QC, trimming, and
RepeatMasker-wrangling scripts.

## Running the MAJIQ / crypTE workflow

This is the most pipeline-like part of the repository. It needs MAJIQ and its
academic license, the Liu BAMs and indexes, a GFF3 annotation, and a
RepeatMasker table. Synapse is enabled by default for this workflow; set
`USE_SYNAPSE=0` in the environment to use local inputs and outputs instead.

1. Install the MAJIQ environment using
   `crypte-majiq-synapse/setup_majiq_academic_env.sh`.
2. Edit `crypte-majiq-synapse/liu_majiq_pipeline_settings.sh` and provide the
   BAM directory, license path, and any reference paths.
3. If using Synapse, configure `SYNAPSE_AUTH_TOKEN` or run `synapse config`.
4. From `crypte-majiq-synapse/`, run:

   ```bash
   bash run_liu_majiq_crypte_workflow.sh
   ```

The workflow builds the MAJIQ data, calculates delta-PSI, exports VOILA results,
then finds splice-junction endpoints that overlap RepeatMasker intervals. The
final calls and summary are written under the configured results directory.

## Data and setup

Most input datasets and reference files are not included here. Some are fetched
from Synapse; others need to be placed at paths set in the scripts or settings
files. Check those paths before running anything, especially the SLURM jobs.
Cluster scripts assume the relevant tools and modules are available on the
system where they run.

Python dependency lists are kept alongside the related code in
`crypte-majiq-synapse/crypte_python_dependencies.txt` and
`crypte-majiq-synapse/ad-tdp43-crossmodal-plots/crossmodal_python_dependencies.txt`.
R packages are generally loaded by the individual R or RMarkdown analyses.
There is no single environment file for the whole repository.

Many notebooks contain saved outputs from earlier runs, and a few analyses
depend on cohort-specific metadata. Those outputs can be useful for context,
but don't guarantee that a fresh run will be reproducable without the same
inputs and software setup.
