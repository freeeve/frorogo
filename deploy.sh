#!/usr/bin/env bash
set -euo pipefail

BUCKET="frorogo.org"
DISTRIBUTION_ID="E1YUJTSVZOMTLD"

echo "Building site with Hugo..."
hugo

echo "Syncing public/ to s3://${BUCKET}..."
aws s3 sync public/ "s3://${BUCKET}" --delete

echo "Invalidating CloudFront cache..."
INVALIDATION_ID=$(aws cloudfront create-invalidation \
  --distribution-id "${DISTRIBUTION_ID}" \
  --paths "/*" \
  --query 'Invalidation.Id' \
  --output text)

echo "CloudFront invalidation created: ${INVALIDATION_ID}"
echo "Track status with: aws cloudfront get-invalidation --distribution-id ${DISTRIBUTION_ID} --id ${INVALIDATION_ID}"
