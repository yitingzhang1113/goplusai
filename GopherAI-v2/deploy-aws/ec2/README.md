# EC2 省钱部署（手动/定时开关机）

适合简历项目：需要演示时开机，平时关机。

## 方案概览
- 使用 **EC2 按需实例**（推荐 t3.micro 或 t4g.micro）
- 用 **Docker** 运行后端服务（镜像来自 ECR 或本地构建）
- 通过脚本一键启动 / 停止服务

## 需要替换的变量
在脚本中替换以下变量：
- `<region>`：AWS 区域，如 `us-east-1`
- `<account>`：AWS 账户 ID
- `<image>`：ECR 镜像，例如 `<account>.dkr.ecr.<region>.amazonaws.com/gopherai:latest`

## 使用步骤（简版）
1) 在 EC2 上安装 Docker（Amazon Linux 2/2023 可按官方文档安装）。
2) 登录 ECR：

   aws ecr get-login-password --region <region> | docker login --username AWS --password-stdin <account>.dkr.ecr.<region>.amazonaws.com

3) 启动服务：

   ./start.sh

4) 停止服务：

   ./stop.sh

## 配置文件
- 默认读取容器内 `/app/config/config.toml`
- 你可以把本地的 `config/` 目录挂载进去（脚本已包含）

## 定时开关机（可选）
- 你可以在 AWS 控制台创建 **EventBridge Scheduler**，定时调用 EC2 Start/Stop。
- 也可以在实例内配置 `cron`，执行 `shutdown -h now` 来定时关机。
