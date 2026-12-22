#!/bin/bash

## Setup

set -e

## Validation

exitcode=0

if [ ! -x "$(command -v aws)" ]; then
   exitcode=1
   echo "Error: AWS CLI not found. See https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html to install the CLI"
fi

if [ -z "$FUNCTION_NAME" ]; then
   exitcode=1
   echo "Error: function name was not supplied"
fi

if [ -z "$FUNCTION_ALIAS" ]; then
   exitcode=1
   echo "Error: function alias was not supplied"
fi

if [ -z "$FUNCTION_VERSION" ]; then
   exitcode=1
   echo "Error: function version was not supplied"
fi

if [ $exitcode -ne 0 ]; then
   exit $exitcode
fi

## Script

# Lambda rejects the update when another change to the function is in progress i.e. when Terraform is adding permissions, so wait and try again
max_attempts=10
attempt=1

while true; do
   exitcode=0
   output=$(aws lambda update-alias --function-name "$FUNCTION_NAME" --name "$FUNCTION_ALIAS" --function-version "$FUNCTION_VERSION" 2>&1) || exitcode=$?

   if [ $exitcode -eq 0 ]; then
      echo "$output"
      break
   fi

   if [[ "$output" != *"ResourceConflictException"* ]] || [ $attempt -ge $max_attempts ]; then
      echo "$output" >&2
      exit $exitcode
   fi

   delay=$((attempt < 5 ? attempt * 2 : 10))
   echo "Another update to $FUNCTION_NAME is in progress, retrying in $delay seconds (attempt $attempt of $max_attempts)"
   sleep $delay
   attempt=$((attempt + 1))
done
