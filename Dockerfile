FROM ubuntu:20.04

ENV DOTNET_ROOT=/usr/share/dotnet \
    PATH=/usr/share/dotnet:$PATH \
    DOTNET_CLI_TELEMETRY_OPTOUT=1

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libicu66 \
        libssl1.1 \
    && curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh \
    && bash /tmp/dotnet-install.sh --channel 11.0 --runtime aspnetcore --install-dir "$DOTNET_ROOT" \
    && rm /tmp/dotnet-install.sh \
    && rm -rf /var/lib/apt/lists/*
