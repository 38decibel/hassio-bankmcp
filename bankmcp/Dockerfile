ARG BANKMCP_VERSION=0.1.16
FROM ghcr.io/noskillish/bankmcp:${BANKMCP_VERSION}

COPY run.sh /run.sh
RUN chmod +x /run.sh

ENTRYPOINT ["/run.sh"]
