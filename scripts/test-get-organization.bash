#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export-dev.bash"

curl -v -X GET ${ENDPOINT_GET_ORG} -u ${AUTH_USER}:${AUTH_PASSWORD}
