#!/usr/bin/env bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"email_address": "example2@example.com", "password": "password2"}' \
     http://localhost:9292/api/v1/login -v
