#!/bin/bash
# Build Lambda deployment package
echo "Zipping lambda_function.py into lambda_function_payload.zip..."
zip -j lambda_function_payload.zip lambda_function.py
