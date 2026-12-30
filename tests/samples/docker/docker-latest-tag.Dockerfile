# ruleid: dockerfile-unpinned-latest-base-image
FROM python:latest
WORKDIR /app

# ok: dockerfile-unpinned-latest-base-image
FROM python:3.12-slim
WORKDIR /app
