FROM mirror.gcr.io/library/mariadb:12.0

# The upstream tag picks up the distribution's security fixes only when it is rebuilt. Install
# them now. The MariaDB packages come from the MariaDB repository, so hold them: the upgrade then
# changes OS packages only, and server patches arrive when upstream rebuilds the tag.
RUN apt-mark hold $(dpkg-query -W -f '${Package} ${Status}\n' | \
    awk '$NF == "installed" && $1 ~ /^(mariadb|galera|libmariadb|mysql-common)/ {print $1}') && \
  apt-get update && \
  DEBIAN_FRONTEND=noninteractive apt-get -y upgrade && \
  rm -rf /var/lib/apt/lists/* && \
  mariadbd --version | grep -q ' 12\.0\.'

ARG BUILD_DATE
ARG VCS_REF
ARG VERSION
LABEL org.opencontainers.image.authors="UNB Libraries <libsupport@unb.ca>" \
  org.opencontainers.image.created="$BUILD_DATE" \
  org.opencontainers.image.description="mariadb:12.0 with the distribution's current security updates." \
  org.opencontainers.image.licenses="GPL-2.0" \
  org.opencontainers.image.revision="$VCS_REF" \
  org.opencontainers.image.source="https://github.com/unb-libraries/docker-mariadb" \
  org.opencontainers.image.title="mariadb" \
  org.opencontainers.image.url="https://github.com/unb-libraries/docker-mariadb" \
  org.opencontainers.image.vendor="University of New Brunswick Libraries" \
  org.opencontainers.image.version="$VERSION"
