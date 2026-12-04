#!/usr/bin/env bash
curl -X PUT -H "Content-Type: application/json" \
     -d '{"email_address": "register.e2e@example.com"}' \
     -c ./tmp/session-auth-code.txt http://localhost:9292/api/v1/pre-register
