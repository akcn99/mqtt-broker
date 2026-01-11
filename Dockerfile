# 1. 指定基础镜像：使用官方轻量级 Mosquitto
FROM eclipse-mosquitto:2.0

# 2. 创建必要的目录
RUN mkdir -p /mosquitto/config /mosquitto/data /mosquitto/log

# 3. 把你刚才写的 mosquitto.conf 复制到容器里的指定位置
# 这一步最关键，它让你的配置生效
COPY mosquitto.conf /mosquitto/config/mosquitto.conf

# 4. 声明对外暴露的端口
EXPOSE 1883
EXPOSE 9001
