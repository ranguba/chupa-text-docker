#!/bin/sh
#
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

set -e
set -u

sudo -H chown -R $(id --name --user): log

(echo "secret_key_base: $(bin/rails secret)") | \
  EDITOR="tee" bin/rails credentials:edit

set -- --disable-security-update-check
if [ -n "${CHUPA_TEXT_PASSENGER_MAX_POOL_SIZE:-}" ]; then
  set -- "$@" --max-pool-size "${CHUPA_TEXT_PASSENGER_MAX_POOL_SIZE}"
fi
if [ "${CHUPA_TEXT_PASSENGER_MAX_REQUESTS:-500}" != "0" ]; then
  set -- "$@" --max-requests "${CHUPA_TEXT_PASSENGER_MAX_REQUESTS:-500}"
fi

xvfb-run passenger start "$@"
