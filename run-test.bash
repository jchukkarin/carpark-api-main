#!/bin/bash

echo "Running all API tests..."

for file in scripts/*.bash; do
  echo "---------------------------------------"
  echo "Running $file"
  echo "---------------------------------------"
  bash "$file"
  echo ""
done

echo "All tests finished."
