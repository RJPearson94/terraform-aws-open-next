#!/bin/bash

## Setup

set -e

## Validation

exitcode=0

if [ ! -x "$(command -v aws)" ]; then
   exitcode=1
   echo "Error: AWS CLI not found. See https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html to install the CLI"
fi

if [ -z "$BUCKET_NAME" ]; then
   exitcode=1
   echo "Error: bucket name was not supplied"
fi

if [ -z "$FOLDER" ]; then
   exitcode=1
   echo "Error: folder was not supplied"
fi

if [ -z "$SOURCE" ]; then
   exitcode=1
   echo "Error: source folder was not supplied"
fi

if [ $exitcode -ne 0 ]; then
   exit $exitcode
fi

## Script

# Only build files from previous deployments are deleted. Files in the current build are kept because they are only uploaded when they change,
# and files outside of _next are kept because the assets for other zones can be stored in the same folder
PREFIX="$FOLDER/_next/"

if [ -z "$(find "$SOURCE/_next" -type f 2>/dev/null | head -n 1)" ]; then
   echo "No build files found in $SOURCE/_next, so nothing will be deleted"
   exit 0
fi

KEYS=$(aws s3api list-objects-v2 --bucket "$BUCKET_NAME" --prefix "$PREFIX" --query 'Contents[].[Key]' --output text)

OBJECTS=""
COUNT=0

delete_objects() {
   if [ $COUNT -eq 0 ]; then
      return
   fi

   REQUEST_FILE=$(mktemp)
   echo "{\"Quiet\": true, \"Objects\": [$OBJECTS]}" > "$REQUEST_FILE"
   ERRORS=$(aws s3api delete-objects --bucket "$BUCKET_NAME" --delete "file://$REQUEST_FILE" --query 'Errors' --output text) || { rm -f "$REQUEST_FILE"; exit 1; }
   rm -f "$REQUEST_FILE"

   # The command succeeds even when some of the objects could not be deleted
   if [ -n "$ERRORS" ] && [ "$ERRORS" != "None" ]; then
      echo "Error: unable to delete some objects. $ERRORS" >&2
      exit 1
   fi

   echo "Deleted $COUNT files from previous deployments"
   OBJECTS=""
   COUNT=0
}

while IFS= read -r KEY; do
   # Ignore anything unexpected, i.e. None is returned when there are no objects
   if [[ "$KEY" != "$PREFIX"* ]] || [ -f "$SOURCE/_next/${KEY#"$PREFIX"}" ]; then
      continue
   fi

   ESCAPED_KEY=${KEY//\\/\\\\}
   ESCAPED_KEY=${ESCAPED_KEY//\"/\\\"}
   OBJECTS="$OBJECTS${OBJECTS:+,}{\"Key\": \"$ESCAPED_KEY\"}"
   COUNT=$((COUNT + 1))

   # A maximum of 1000 objects can be deleted in a request
   if [ $COUNT -eq 1000 ]; then
      delete_objects
   fi
done <<< "$KEYS"

delete_objects
