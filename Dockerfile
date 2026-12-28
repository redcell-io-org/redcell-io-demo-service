FROM python:3.12-slim
LABEL org.opencontainers.image.source="https://github.com/redcell-io-org/redcell-io-demo-service"
WORKDIR /app
COPY app.py .
USER 65534:65534
EXPOSE 8080
CMD ["python", "app.py"]
