#!/bin/bash

echo "Checking Docker container..."

if ! docker inspect my-nginx >/dev/null 2>&1; then
    echo "ERROR: Container does not exist."
    exit 1
fi

STATUS=$(docker inspect -f '{{.State.Running}}' my-nginx)

if [ "$STATUS" != "true" ]; then
    echo "ERROR: Container is not running."
    exit 1
fi

if ! curl -fsS http://localhost:8080 >/dev/null; then
    echo "ERROR: Nginx is not responding."
    exit 1
fi

echo "SUCCESS!"
echo "Nginx container is running."
echo "HTTP response is working."
echo "Congratulations! Lab completed."

exit 0
