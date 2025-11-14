#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
. "$SCRIPT_DIR/../export.bash"

APIKEY=demo-api-key
DAT_TEMPLATE=template.json

cat << EOF > ${DAT_TEMPLATE}
{
  "ApiKey": "xxxxxxx",
  "KeyDescription": "API for web uploader",
  "RolesList" : "UPLOADER"
}
EOF

curl -s -X POST ${ENDPOINT_ADD_KEY} -u ${AUTH_USER}:${AUTH_PASSWORD} \
    -d "@${DAT_TEMPLATE}" \
    -H "Content-Type: application/json"
