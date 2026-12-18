FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

RUN mamba install -y -c conda-forge \
        quarto \
        r-quarto \
        r-rmarkdown \
        r-sf \
        r-terra \
        r-tidyverse \
    && \
    conda clean -afy && \
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

USER $NB_USER




