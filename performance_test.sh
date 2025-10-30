#!/bin/bash

# Start the server in the background
./shittyd -F &
SERVER_PID=$!

# Wait for the server to start
sleep 1

# Run the benchmark
hey -n 10000 -c 100 http://localhost:3000/

# Kill the server
kill $SERVER_PID
