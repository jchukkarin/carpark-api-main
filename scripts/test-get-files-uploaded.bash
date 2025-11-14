#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export-dev.bash"

BASE64_AUTH_JWT=$(echo -n ${AUTH_JWT} | base64 -w0)
DAT_TEMPLATE=template.json

SEARCH=

curl -s -X GET "${ENDPOINT_GET_FILES}?FullTextSearch=${SEARCH}" \
    -u ${AUTH_USER}:${AUTH_PASSWORD_VIEWER}

curl -s -X GET "${ENDPOINT_GET_FILES}Count?FullTextSearch=${SEARCH}" \
    -u ${AUTH_USER}:${AUTH_PASSWORD_VIEWER}
