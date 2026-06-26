#!/usr/bin/env bash
set -e
BASE_URL=${BASE_URL:-http://localhost:8080}

echo "1. Health endpoint should be public"
curl -i "$BASE_URL/actuator/health"

echo "\n2. Secure endpoint without token should return 401"
curl -i "$BASE_URL/api/secure/profile"

echo "\n3. Login with valid user credentials"
TOKEN=$(curl -s -X POST "$BASE_URL/api/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"username":"user","password":"User@12345"}' | python3 -c "import sys,json; print(json.load(sys.stdin)['accessToken'])")

echo "Token received successfully"

echo "\n4. Secure endpoint with token should return 200"
curl -i "$BASE_URL/api/secure/profile" -H "Authorization: Bearer $TOKEN"

echo "\n5. Admin endpoint with USER token should return 403"
curl -i "$BASE_URL/api/secure/admin/report" -H "Authorization: Bearer $TOKEN"

echo "\n6. Encryption endpoint should return encrypted value"
curl -i -X POST "$BASE_URL/api/secure/encrypt" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"plainText":"Sensitive payroll data"}'
