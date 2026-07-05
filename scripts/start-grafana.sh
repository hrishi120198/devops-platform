#!/bin/bash

echo "Starting Grafana port-forward..."

nohup kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring \
  > grafana-port-forward.log 2>&1 &

sleep 2

echo "Grafana is starting..."
echo "URL: http://localhost:3000"
echo "Log: grafana-port-forward.log"
