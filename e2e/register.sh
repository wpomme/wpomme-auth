#!/usr/bin/env bash
AUTH_CODE="${1:-XXXXXX}"
curl -X PUT -H "Content-Type: application/json" \
     -b ./tmp/session-auth-code.txt \
     -d "$(jq -n --arg code "$AUTH_CODE" '{"auth_code": $code, "account_name": "taro", "password": "reg-password"}')" \
     http://localhost:9292/api/v1/register
