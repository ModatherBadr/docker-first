# Docker First — Hello Container (P2D)

## What is an Image vs a Container?
- **Image:** A read-only template containing the application code, runtime, libraries, and filesystem snapshot. Seen as an entry in `docker images` (e.g., `hello-app:latest`, ID `7e38d6c6557`).
- **Container:** A runnable, isolated instance created from an image with its own writable layer and process. Seen via `docker ps` while running and `docker ps -a` when stopped.

## Base Image Justification
I chose `alpine:3.20` because it is extremely small (~7-12 MB) and includes a POSIX `/bin/sh`, avoiding the 163 MB disk usage (45.9 MB compressed content) of `ubuntu:latest` for a simple shell script.

## Image Size Comparison
- **hello-app (alpine:3.20):** 12.1 MB disk usage (3.63 MB content size)
- **ubuntu:latest:** 163 MB disk usage (45.9 MB content size)

## Build and Run (from a clean clone)

```bash
docker build -t hello-app .
docker run --name hello-container hello-app
docker logs hello-container
docker rm -f hello-container

## Output via docker logs
Hello, my name is Modather Badr.
Today's date is: Sun Dec 20 11:51:34 UTC 2026
A container is an isolated, lightweight runtime environment created from an image that packages code and its dependencies to run consistently anywhere.

##Bonus
Added .dockerignore to exclude README.md and .git from the build context (build context size: 23.55kB).

Verified on WSL Ubuntu with Alpine base image.
