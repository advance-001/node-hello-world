# 1. 选择当前活跃的 LTS Alpine 镜像作为基础，兼顾安全与体积
FROM node:22-alpine

# 2. 设置工作目录
WORKDIR /app

# 3. 先复制包管理文件，利用 Docker 缓存优化构建速度
COPY package*.json ./

# 4. 设置国内镜像源并安装依赖，随后清理缓存以减小镜像体积
RUN npm config set registry https://registry.npmmirror.com \
    && npm install \
    && npm cache clean --force

# 5. 复制项目其余源代码
COPY . .

# 6. 声明暴露端口（需与你的应用实际监听端口一致）
EXPOSE 3000

# 7. 启动应用
CMD ["npm", "start"]

