FROM node:22-slim AS web-builder
WORKDIR /web
COPY web/package.json web/package-lock.json ./
RUN npm ci
COPY web/ .
RUN npm run build

FROM python:3.12-slim AS python-builder
RUN pip install --no-cache-dir uv

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project --compile-bytecode

FROM python:3.12-slim AS runtime

WORKDIR /app

ENV PATH="/app/.venv/bin:$PATH"

COPY --from=python-builder /app/.venv /app/.venv
COPY app/ app/
COPY --from=web-builder /app/static/dist/ app/static/dist/
COPY run.py .

RUN mkdir -p /app/data

# Hugging Face Spaces 要求使用 7860 端口
ENV HOST=0.0.0.0
ENV PORT=7860
ENV TIMEZONE=Asia/Shanghai
ENV TZ=Asia/Shanghai
# Hugging Face Spaces 使用 HTTPS，需要开启 Secure Cookies
ENV SECURE_COOKIES=true

EXPOSE 7860

CMD ["python", "run.py"]
