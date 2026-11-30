#!/usr/bin/env bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"email_address": "example2@example.com", "password": "another-password"}' \
     http://localhost:9292/api/v1/login
