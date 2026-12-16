FROM rocker/r-ver:4.4.2

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    pandoc \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://quarto.org/download/latest/quarto-linux-amd64.deb" -o /tmp/quarto.deb \
    && dpkg -i /tmp/quarto.deb \
    && rm /tmp/quarto.deb

RUN R -e "install.packages(c('shiny', 'ggplot2', 'dplyr', 'readr', 'rmarkdown'), repos='https://cloud.r-project.org')"

WORKDIR /app
COPY . /app

EXPOSE 8080

CMD ["sh", "-c", "quarto serve NKTMinhh.qmd --host 0.0.0.0 --port ${PORT:-8080}"]
