#!/bin/bash

echo "=== STATUS SERVISA ==="
docker compose ps

echo
echo "=== READINESS CHECK ==="
curl --max-time 5 -s http://localhost:8080/readyz | jq

echo
echo "=== API LOGOVI ==="
docker logs ticketing-api --tail 20

echo
echo "=== WORKER LOGOVI ==="
docker logs ticketing-redis --tail 10
