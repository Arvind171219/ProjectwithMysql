#!/bin/bash

echo "=========================================="
echo "Spring Boot User API Test Script"
echo "=========================================="
echo ""

BASE_URL="http://localhost:8080/api/users"

echo "[1] Creating User - John Doe"
curl -X POST $BASE_URL \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john.doe@example.com"}'
echo -e "\n"

sleep 1

echo "[2] Creating User - Alice Johnson"
curl -X POST $BASE_URL \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice Johnson","email":"alice.johnson@example.com"}'
echo -e "\n"

sleep 1

echo "[3] Creating User - Bob Williams"
curl -X POST $BASE_URL \
  -H "Content-Type: application/json" \
  -d '{"name":"Bob Williams","email":"bob.williams@example.com"}'
echo -e "\n"

sleep 1

echo "[4] Getting All Users"
curl -X GET $BASE_URL
echo -e "\n"

sleep 1

echo "[5] Getting User with ID 1"
curl -X GET $BASE_URL/1
echo -e "\n"

sleep 1

echo "[6] Getting User by Email"
curl -X GET $BASE_URL/email/john.doe@example.com
echo -e "\n"

sleep 1

echo "[7] Updating User with ID 1"
curl -X PUT $BASE_URL/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"John Smith","email":"john.smith@example.com"}'
echo -e "\n"

sleep 1

echo "[8] Getting Updated User"
curl -X GET $BASE_URL/1
echo -e "\n"

sleep 1

echo "[9] Deleting User with ID 3"
curl -X DELETE $BASE_URL/3
echo -e "\n"

sleep 1

echo "[10] Final User List"
curl -X GET $BASE_URL
echo -e "\n"

echo "=========================================="
echo "Test Complete!"
echo "=========================================="