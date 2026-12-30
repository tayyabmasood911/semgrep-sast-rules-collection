FROM python:3.12-slim
WORKDIR /app
# ruleid: dockerfile-running-as-root
ENTRYPOINT ["python", "app.py"]

FROM python:3.12-slim AS hardened
WORKDIR /app
RUN useradd --create-home appuser
USER appuser
# ok: dockerfile-running-as-root
ENTRYPOINT ["python", "app.py"]
