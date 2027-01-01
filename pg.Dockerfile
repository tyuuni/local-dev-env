FROM docker.io/library/postgres:18

# 安装 pgaudit 扩展包
RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql-18-pgaudit \
    && rm -rf /var/lib/apt/lists/*
