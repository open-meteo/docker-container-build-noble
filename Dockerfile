FROM swift:6.3.1-noble as build

ENV DEBIAN_FRONTEND=noninteractive
RUN <<-SHELL /bin/bash -eo pipefail
apt update && apt install -y wget gpg curl ca-certificates lsb-release
wget -nv -O - https://raw.githubusercontent.com/patrick-zippenfenig/ecCodes-ubuntu/main/scripts/install.sh | bash
wget https://apache.jfrog.io/artifactory/arrow/ubuntu/apache-arrow-apt-source-latest-noble.deb
apt install -y -V ./apache-arrow-apt-source-latest-noble.deb
apt update && apt install -y libnetcdf-dev libeccodes-dev build-essential libparquet-glib-dev && rm -rf /var/lib/apt/lists/*
SHELL
