FROM alpine:3.20
# ruleid: dockerfile-sensitive-socket-mount
VOLUME /var/run/docker.sock

FROM alpine:3.20 AS safe
# ok: dockerfile-sensitive-socket-mount
VOLUME /var/lib/app/data
