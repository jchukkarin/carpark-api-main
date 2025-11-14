#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export-dev.bash"

TOKEN_BASE64=$(echo -n ${TOKEN} | base64 -w0)

curl -s -X POST ${ENDPOINT_GET_KEYS} -u ${AUTH_USER}:${AUTH_PASSWORD}
