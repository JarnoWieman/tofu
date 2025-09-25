#!/bin/bash
# Build Lambda deployment package
echo "Zipping lambda_function.py into bootstrap.zip..."
zip -j ./../.build/bootstrap.zip ./lambda_function.py
