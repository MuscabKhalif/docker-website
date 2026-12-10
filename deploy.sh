#!/bin/bash
echo "Stopping old container..."
docker stop website
docker rm website

echo "Building new image..."
docker build -t my-website .

echo "Starting new container..."
docker run -d -p 8080:80 --name website my-website

echo "Done! Visit http://localhost:8080"
