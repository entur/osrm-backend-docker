# The upstream image is published per distribution; only the -debian variant is built
# for current releases. Its major.minor must match data.osrmVersion in
# helm/osrm/values.yaml (checked in CI) because graph data is locked to major.minor.
FROM ghcr.io/project-osrm/osrm-backend:v26.11.0-debian

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

COPY profiles/. /opt/
COPY profiles/lib/. /opt/lib/

# uid/gid 1000 match runAsUser/runAsGroup in the Helm chart
RUN groupadd --gid 1000 appuser && useradd --uid 1000 --gid 1000 --create-home appuser

EXPOSE 5000
