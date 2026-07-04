FROM debian:12-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV STEAMCMDDIR=/opt/steamcmd
ENV PATH="${STEAMCMDDIR}:${PATH}"

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
      ca-certificates curl tar gzip procps tini gosu \
      lib32gcc-s1 lib32stdc++6 \
      libgcc-s1:i386 libstdc++6:i386 \
      libcurl4 libcurl4:i386 \
      libssl3 libssl3:i386 \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd -g 1000 steam && \
    useradd -m -u 1000 -g 1000 steam && \
    mkdir -p /opt/steamcmd /server /config /logs && \
    curl -fsSL https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz \
    | tar -xz -C /opt/steamcmd && \
    chown -R steam:steam /opt/steamcmd /server /config /logs

COPY entrypoint.sh /entrypoint.sh

RUN chmod 755 /entrypoint.sh

WORKDIR /server

ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]
