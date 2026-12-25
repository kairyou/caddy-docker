# caddy-docker
Caddy v2.11.9 + caddy-dns

[Docker Hub](https://hub.docker.com/r/kairyou/caddy-docker)

```sh
docker pull kairyou/caddy-docker:2.11.9
```

DNS providers: DNSPod, Alidns, Gandi, and Cloudflare. Provider versions are pinned
in the Dockerfile. The DNSPod module uses an xcaddy replacement pinned to a
commit in `kairyou/caddy-dns-dnspod` so ACME DNS-01 can match the TXT record
after creation and remove it by ID.

Pushes to `main` and manual runs of the Docker Image CI workflow build and publish
`linux/amd64` and `linux/arm64` images with the `2.11.9`, `latest`, and build date
tags. The workflow summary records the published image digest. Use the version
tag or the verified digest for deployments, and test the published image before
upgrading an existing application.

When upgrading Caddy, update both Dockerfile base versions, the `xcaddy build`
version, and the workflow's `VERSION` value.
