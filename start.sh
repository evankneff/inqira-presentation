#!/bin/bash

# Inqira Presentation Starter Script
# Automatically finds an available port and opens the presentation

echo "🎯 Starting Inqira Presentation..."

# Function to find an available port
find_port() {
    local port=8080
    while lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; do
        port=$((port + 1))
    done
    echo $port
}

# Find available port
PORT=$(find_port)

echo "📡 Starting server on port $PORT..."

# Start server and open browser
npx http-server -p $PORT -o

echo "✅ Presentation running at http://localhost:$PORT"
echo "Press Ctrl+C to stop"
