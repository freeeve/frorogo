# Front Royal Go

Website for Front Royal Go, a Go (baduk/weiqi) club in Front Royal, Virginia.

https://frorogo.org

## Prerequisites

- [Hugo](https://gohugo.io/) (extended edition)
- [AWS CLI](https://aws.amazon.com/cli/) (for deployment)

## Local Development

```bash
hugo server
```

Site will be available at http://localhost:1313.

## Deploy

```bash
./deploy.sh
```

Builds the site, syncs to S3, and invalidates the CloudFront cache.

## Infrastructure

Hosted on AWS (S3 + CloudFront + Route 53). Deployment requires AWS CLI credentials with access to the target account. See `deploy.sh` for details.
