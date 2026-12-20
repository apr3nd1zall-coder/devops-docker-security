FROM docker:29-cli
RUN apk add --no-cache git
COPY --chmod=0755 builder.sh /usr/local/bin/builder.sh
ENTRYPOINT ["/usr/local/bin/builder.sh"]
