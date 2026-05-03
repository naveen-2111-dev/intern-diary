#!/bin/bash

BASE_URL="https://vtuapi.internyet.in/api/v1"
COOKIE_FILE="cookies.txt"

read -p "Enter Email: " EMAIL
read -s -p "Enter Password: " PASSWORD
echo ""

echo "Logging in..."

login_response=$(curl -s -c $COOKIE_FILE \
  -X POST "$BASE_URL/auth/login" \
  -H "Accept: application/json" \
  -H "Content-Type: application/json" \
  --data-raw "{\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}")

success=$(echo "$login_response" | jq -r '.success')

if [ "$success" != "true" ]; then
  echo "Login failed."
  echo "$login_response"
  exit 1
fi

echo "Login successful."

echo "Fetching first page..."

response=$(curl -s -b $COOKIE_FILE \
  "$BASE_URL/student/internship-diaries?page=1")

last_page=$(echo "$response" | jq -r '.data.last_page')

echo "Total pages: $last_page"

OUTPUT_FILE="all_diaries.json"
echo "[]" > $OUTPUT_FILE

TEMP_FILES=()

for ((page=1; page<=last_page; page++))
do
  echo "Fetching page $page..."

  page_file="page_$page.json"

  curl -s -b $COOKIE_FILE \
    "$BASE_URL/student/internship-diaries?page=$page" \
    | jq '.data.data' > $page_file

  TEMP_FILES+=("$page_file")
done

echo "Merging all pages..."

jq -s 'add' "${TEMP_FILES[@]}" > $OUTPUT_FILE

echo "All data saved to $OUTPUT_FILE"

rm -f page_*.json

echo "🧹 Cleanup done."