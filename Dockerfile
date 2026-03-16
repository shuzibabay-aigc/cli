FROM eceasy/cli-proxy-api:latest

# HF Space 默认要求 7860 端口
EXPOSE 7860

# 覆盖默认端口
ENV PORT=7860

# 时区设置
ENV TZ=Asia/Shanghai

# 启用远程管理面板
ENV MANAGEMENT_ALLOW_REMOTE=true

# 数据目录（存储凭证和日志）
VOLUME ["/data"]

# 复制配置文件
COPY config.yaml /CLIProxyAPI/config.yaml

# 创建凭证存储目录
RUN mkdir -p /root/.cli-proxy-api

WORKDIR /CLIProxyAPI

CMD ["./CLIProxyAPI"]
