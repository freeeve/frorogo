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

- **S3** — static file hosting (`frorogo.org` bucket)
- **CloudFront** — CDN with HTTPS (distribution `E1YUJTSVZOMTLD`)
- **Route 53** — DNS for `frorogo.org` and `www.frorogo.org`
- **ACM** — TLS certificate (us-east-1)
