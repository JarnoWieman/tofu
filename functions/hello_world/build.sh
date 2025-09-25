#!/bin/bash
# Build Lambda deployment package
set -e
GOOS=linux GOARCH=amd64 go build -o ./bootstrap main.go
zip ./.build/bootstrap.zip ./bootstrap
mv ./bootstrap ./.build/
