FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
LABEL org.opencontainers.image.source="https://github.com/redcell-io-org/redcell-io-demo-service"
WORKDIR /app
COPY app.py .
USER 65534:65534
EXPOSE 8080
CMD ["python", "app.py"]
