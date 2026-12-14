#!/bin/bash
port=8081
pages="index.html catalog.html cart.html"

for page in $pages; do
  code=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:$port/$page")
  if [ "$code" -eq 200 ]; then
    echo "$page: $code — работает"
  else
    echo "$page: $code — ошибка"
  fi
done
