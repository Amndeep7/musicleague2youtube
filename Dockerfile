FROM ubuntu:24.04 AS builder

RUN apt-get update && apt-get install -y --no-install-recommends build-essential git ca-certificates

RUN git clone https://github.com/dbro/csvquote.git

WORKDIR /csvquote

# RUN sed -i '3s/$/ -static/' Makefile # the csvquote project does not statically compile the application but ubuntu provides a dynamic libc it seems

RUN make && make install

FROM ubuntu:24.04 AS runner

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl jq sleepenh && rm -rf /var/lib/apt/lists*

COPY --from=builder /usr/local/bin/csvquote /usr/local/bin/csvquote

COPY --chmod=755 ml2yt /usr/local/bin/ml2yt

WORKDIR /ml2yt

ENTRYPOINT ["ml2yt"]
