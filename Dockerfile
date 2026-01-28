# Docker image for JSParser
# Usage: docker build -t jsparser . && docker run -p 8008:8008 jsparser

FROM python:3.11-slim

LABEL "Author"="Keith Hoodlet <keith@attackdriven.io>"
LABEL "Version"="2.0"
LABEL "Description"="Parse JavaScript files for URL paths with SSRF protection"

RUN mkdir -p /var/www/jsparser
WORKDIR /var/www/jsparser

COPY . /var/www/jsparser/

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    build-essential \
    libcurl4-openssl-dev \
    git && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --upgrade pip setuptools && \
    pip install -r requirements.txt

EXPOSE 8008
ENTRYPOINT ["python", "handler.py", "-p", "8008"]