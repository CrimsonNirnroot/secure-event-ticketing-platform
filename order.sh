#!/bin/bash

echo "=== Kreacija Narudzbe ==="

curl -s -X POST http://localhost:8080/tickets/purchase \
  -H "Content-Type: application/json" \
  -d '{"eventId":"evt-1001","customerEmail":"student@example.com","quantity":2}' | jq

echo
echo
echo "Cekanje..."
sleep 3

echo
echo "=== Narudzbe u bazi ==="

curl -s http://localhost:8080/tickets/orders | jq

echo
