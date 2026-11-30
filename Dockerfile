# File System Simulator (C). Builds DSProj.c; the simulated file system lives in memory only.
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS build
RUN apt-get update     && apt-get install -y --no-install-recommends gcc libc6-dev     && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY DSProj.c .
RUN gcc -O2 -o fss DSProj.c

FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS runtime
RUN useradd --uid 10001 --no-create-home --shell /usr/sbin/nologin app
COPY --from=build /src/fss /app/fss
USER app
ENTRYPOINT ["/app/fss"]
