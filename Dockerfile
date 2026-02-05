FROM docker.code.firfe.work/lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY ./代码 /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5177" ]

# 暴露端口
EXPOSE 5177

LABEL 原项目地址="https://github.com/d07RiV/diabloweb"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/diablo1web"
LABEL Gitee主页="https://gitee.com/firfe/diablo1web"

# docker buildx build --platform linux/amd64 --tag firfe/diablo1web:2026.02.05 --load .
# docker buildx build --platform linux/arm64 --tag firfe/diablo1web:2026.02.05-arm64 --load .
