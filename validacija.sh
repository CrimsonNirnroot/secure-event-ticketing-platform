#!/bin/bash

echo "=== HEALTH ==="
curl -s http://localhost:8080/healthz
echo

echo
echo "=== READY ==="
curl -s http://localhost:8080/readyz
echo

echo
echo "=== EVENTS ==="
curl -s http://localhost:8080/events
echo
