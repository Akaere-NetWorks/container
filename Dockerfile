FROM debian:trixie-slim

# 设置环境变量避免交互式提示
ENV DEBIAN_FRONTEND=noninteractive

# 更新包列表并安装所需工具
RUN apt-get update && \
    apt-get install -y \
    wget \
    traceroute \
    dnsutils \
    bgpq4 \
    curl \
    bash \
    python3 \
    python3-pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /app

# 默认命令
CMD ["/bin/bash"]
