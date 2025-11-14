#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export-dev.bash"

USER=tpthemes@gmail.com

curl -X GET ${ENDPOINT_GET_USER_ALLOWED_ORG}/${USER} -u ${AUTH_ADMIN_USER}:${AUTH_ADMIN_PASSWORD}
