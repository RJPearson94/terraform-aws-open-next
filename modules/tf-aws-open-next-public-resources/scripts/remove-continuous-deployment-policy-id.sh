#!/bin/bash

## Setup

set -e

## Validation

exitcode=0

if [ ! -x "$(command -v aws)" ]; then
   exitcode=1
   echo "Error: AWS CLI not found. See https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html to install the CLI"
fi

if [ -z "$CDN_PRODUCTION_ID" ]; then
   exitcode=1
   echo "Error: production CDN ID was not supplied"
fi

if [ $exitcode -ne 0 ]; then
   exit $exitcode
fi

## Script

# Use a unique file as the script can run for multiple distributions at the same time
CONFIG_FILE=$(mktemp)
trap 'rm -f "$CONFIG_FILE"' EXIT

ETAG=$(aws cloudfront get-distribution --id "$CDN_PRODUCTION_ID" --query 'ETag' --output text)

aws cloudfront get-distribution --id "$CDN_PRODUCTION_ID" | \
    jq '.Distribution.DistributionConfig.ContinuousDeploymentPolicyId=""' | \
    jq .Distribution.DistributionConfig > "$CONFIG_FILE"
aws cloudfront update-distribution --id "$CDN_PRODUCTION_ID" --distribution-config "file://$CONFIG_FILE" --if-match "$ETAG" > /dev/null

DESIRED_STATE="Deployed"
INTERVAL=60

while true; do
    STATUS=$(aws cloudfront get-distribution --id "$CDN_PRODUCTION_ID" --query 'Distribution.Status' --output text)

    if [ "$STATUS" == "$DESIRED_STATE" ]; then
        echo "Distribution $CDN_PRODUCTION_ID reached state $DESIRED_STATE."
        break
    else
        echo "Current status of $CDN_PRODUCTION_ID is $STATUS. Waiting for $DESIRED_STATE..."
    fi

    sleep $INTERVAL
done
