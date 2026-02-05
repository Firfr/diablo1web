# 网页版暗黑破坏神1

可以直接点击试玩，也可以上传自己购买的游戏的`DIABDAT.MPQ`文件玩。  
由于原项目最新的更新是2021年4月，因此最新的暗黑破坏神的`DIABDAT.MPQ`文件是否支持未知。

- 原项目地址
  - 官网 https://d07riv.github.io/diabloweb/
  - GitHub仓库 https://github.com/d07RiV/diabloweb
- 我汉化和构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/diablo1web
  - Gitee仓库 https://gitee.com/firfe/diablo1web
  - DockerHub https://hub.docker.com/r/firfe/diablo1web

## 汉化&修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：2026.02.05

首先感谢原作者的开源。  
原项目没有中文和docker镜像，我汉化和制作了docker镜像。

修改说明
- 增加修改部分具体见 [汉化和修改.md](./汉化和修改.md)。
- 首页汉化，由于游戏本身源码是二进制的因此没有汉化。
- 所有远程文件做了本地化处理。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。也厚颜期待您的打赏。

如有其他问题，请提`issues`，或发送B站私信。

## 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5177`。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/diablo1web:2026.02.05
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/diablo1web:2026.02.05-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/diablo1web:2026.02.05
    ```
  - ARM64镜像
    ```bash
    firfe/diablo1web:2026.02.05-arm64
    ```

## 部署

### docker run 命令部署

```bash
docker run -d \
--name diablo1web \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5177:5177 \
swr.cn-north-4.myhuaweicloud.com/firfe/diablo1web:2026.02.05
```

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: diablo1web
services:
  diablo1web:
    container_name: diablo1web
    image: swr.cn-north-4.myhuaweicloud.com/firfe/diablo1web:2026.02.05
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5177:5177
```

### 更多配置

- 指定端口
  - docker run 命令
    - 在命令末尾追加 `-p 端口`
  - compose
    - 添加与 `image` 同级配置 `command: ["-p", "自定义端口"]`

## 效果截图

<img src="图片/游戏.jpg" style="max-width: 500px;" />
