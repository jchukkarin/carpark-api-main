#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export-local.bash"

TOKEN_BASE64=$(echo -n ${TOKEN} | base64 -w0)

curl -X GET ${ENDPOINT_GET_USERS} -H "Authorization: Bearer ${TOKEN_BASE64}"
