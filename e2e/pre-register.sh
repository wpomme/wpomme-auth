#!/usr/bin/env bash
curl -X PUT -H "Content-Type: application/json" \
     -d '{"email_address": "example_e2e_new@example.com"}' \
     http://localhost:9292/api/v1/pre-register -v
