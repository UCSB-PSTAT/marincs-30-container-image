FROM registry.cloud.college.ucsb.edu/ucsb/rstudio-base:latest

LABEL maintainer="LSIT Systems <lsitops@ucsb.edu>"

USER root

#RUN R -e "install.packages(c('<library>', '<library>'), repos = 'https://cloud.r-project.org/', Ncpus = parallel::detectCores())"

#RUN mamba install -y -c conda-forge -c r\
RUN mamba install -y \
    pandas \
    plotnine \
    quarto \
    r-markdown \
    r-sf \
    r-terra \
    r-tidyverse \
    siuba \
    && \
    conda clean -afy && \
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

# python3.14 breaks us, see https://github.com/NixOS/nixpkgs/pull/591189
RUN sed -i 's,from pandas.core.reshape.util import cartesian_product,,g' /opt/conda/lib/python3.14/site-packages/siuba/dply/verbs.py

USER $NB_USER

