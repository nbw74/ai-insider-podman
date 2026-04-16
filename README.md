# ai-insider-podman

Containerize AI Insider application. Allow run this app as web-service with Podman and Systemd (podman quadlet).

1. Build container image with `podman build -t ai-insider:latest .`
1. Setup systemd service for rootless podman container by the declarative way: `podman quadlet install ai-insider.container`
1. Run your app: `systemd --user start ai-insider.service`
1. Show quadlet status: `podman quadlet list`, `systemd --user status ai-insider.service`
1. (Optionally) expose your app with Nginx reverse proxy.
