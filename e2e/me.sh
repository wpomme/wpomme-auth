#!/usr/bin/env bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"email_address": "example2@example.com", "password": "password2"}' \
     -c - http://localhost:9292/api/v1/login | \
curl -X GET -H "Content-Type: application/json" \
     -b - http://localhost:9292/api/v1/me -v
