FROM ghcr.io/flathub/flatpak-external-data-checker:latest

RUN apt-get update && \
    apt-get install -y gh jq parallel curl python3-rfc3339-validator python3-rfc3987 python3-json-pointer && \
    apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

ADD gh-ls-org /usr/local/bin/gh-ls-org
ADD entrypoint.sh /entrypoint.sh
COPY report_coverage.py /checker-summary/

ENTRYPOINT ["/entrypoint.sh"]
