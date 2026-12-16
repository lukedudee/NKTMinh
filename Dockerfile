FROM rocker/r-ver:4.4.2

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    g++ \
    cmake \
    curl \
    ca-certificates \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libfontconfig1-dev \
    libharfbuzz-dev \
    libfribidi-dev \
    libfreetype6-dev \
    libpng-dev \
    libtiff5-dev \
    libjpeg-dev \
    libicu-dev \
    libgit2-dev \
    pandoc \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://quarto.org/download/latest/quarto-linux-amd64.deb" -o /tmp/quarto.deb \
    && dpkg -i /tmp/quarto.deb \
    && rm /tmp/quarto.deb

RUN R -e "install.packages(c('shiny', 'ggplot2', 'dplyr', 'readr', 'rmarkdown', 'bslib', 'httpuv', 'sass', 'fs'), repos='https://cloud.r-project.org', Ncpus=1); \
    for (p in c('shiny', 'ggplot2', 'dplyr', 'readr', 'rmarkdown')) { \
      if (!requireNamespace(p, quietly = TRUE)) stop(paste('Missing package:', p)) \
    }"

WORKDIR /app
COPY . /app

EXPOSE 8080

CMD ["sh", "-c", "quarto serve NKTMinhh.qmd --host 0.0.0.0 --port ${PORT:-8080}"]
