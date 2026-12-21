# Copyright (C) 2017-2025  Sutou Kouhei <kou@clear-code.com>
#
# This library is free software; you can redistribute it and/or
# modify it under the terms of the GNU Lesser General Public
# License as published by the Free Software Foundation; either
# version 2.1 of the License, or (at your option) any later version.
#
# This library is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# Lesser General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public
# License along with this library; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA

FROM debian:trixie
LABEL org.opencontainers.image.authors="https://ranguba.org/"
LABEL org.opencontainers.image.vendor="Ranguba project"

RUN \
  echo "debconf debconf/frontend select Noninteractive" | \
    debconf-set-selections

RUN \
  apt update && \
  apt install -y -V \
    abiword \
    apache2 \
    apache2-dev \
    curl \
    g++ \
    gcc \
    git \
    libapr1-dev \
    libaprutil1-dev \
    libcairo2-dev \
    libffi-dev \
    libreoffice \
    libyaml-dev \
    make \
    ruby \
    ruby-dev \
    sudo \
    tzdata \
    xvfb \
    zlib1g-dev && \
  apt clean && \
  rm -rf /var/lib/apt/lists/* && \
  rm -rf /var/cache/apt/archives/*

RUN \
  gem install \
    base64 \
    bundler \
    rake \
    stringio

COPY \
   etc/sudoers.d/* \
  /etc/sudoers.d/
RUN \
  chmod 600 /etc/sudoers.d/* && \
  chown root:root /etc/sudoers.d/*

RUN \
  useradd \
    --create-home \
    chupa-text
RUN adduser chupa-text sudo

USER chupa-text
WORKDIR /home/chupa-text

ENV RAILS_ENV=production
ENV MALLOC_ARENA_MAX=2

ENV CHUPA_TEXT_DOCKER_VERSION=2026.12.11.0
RUN git clone --depth 1 https://github.com/ranguba/chupa-text-http-server.git

COPY \
   home/chupa-text/chupa-text-http-server/* \
  /home/chupa-text/chupa-text-http-server/
RUN \
  sudo chown -R chupa-text:chupa-text \
    /home/chupa-text/chupa-text-http-server/

WORKDIR /home/chupa-text/chupa-text-http-server
RUN \
  sudo apt update && \
  bundle config set --local path "vendor/bundle" && \
  bundle config set --local without "development test" && \
  bundle install --jobs=1 && \
  sudo gem install passenger && \
  passenger-config install-standalone-runtime --auto && \
  passenger-config build-native-support && \
  sudo apt clean && \
  sudo rm -rf /var/lib/apt/lists/* && \
  sudo rm -rf /var/cache/apt/archives/*

RUN bin/rails assets:precompile

CMD ./start.sh
