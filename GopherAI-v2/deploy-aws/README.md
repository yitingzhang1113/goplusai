# 在 AWS 上部署 GopherAI（简要步骤）

下面是一个最小可行的流程，使用 Docker + ECR + ECS Fargate 部署后端服务。前提：你有一个 AWS 账户并已配置好 CLI 权限。

1) 构建镜像并推送到 ECR

- 登录 ECR（替换为你自己的 AWS 账户和 region）

  aws ecr get-login-password --region <region> | docker login --username AWS --password-stdin <account>.dkr.ecr.<region>.amazonaws.com

- 创建仓库（如果尚不存在）

  aws ecr create-repository --repository-name gopherai --region <region>

- 标记并推送镜像

  docker build -t gopherai:latest -f GopherAI-v2/Dockerfile GopherAI-v2/
  docker tag gopherai:latest <account>.dkr.ecr.<region>.amazonaws.com/gopherai:latest
  docker push <account>.dkr.ecr.<region>.amazonaws.com/gopherai:latest

  2) 在 ECS 上运行（Fargate 推荐）

- 在 AWS 控制台或使用 CLI 创建任务定义，引用 ECR 镜像并暴露 9090 端口；
- 设置环境变量：数据库、Redis、RabbitMQ、模型服务地址等（切勿在代码里写明密钥，使用 Secrets Manager 或 ECS task secrets 注入）。

3) **更省钱的 EC2 手动开关机（简历项目推荐）**

- 如果你是简历项目、只需要演示，推荐用 EC2 + 手动/定时开关机。
- 已提供脚本与说明：`deploy-aws/ec2/README.md`、`deploy-aws/ec2/start.sh`、`deploy-aws/ec2/stop.sh`

3) 模型/向量服务（阿里云到 AWS 的迁移注意点）

- 本项目默认通过配置文件中的 `ragModelConfig.baseUrl` 调用向量/模型服务。阿里云的 `dashscope.aliyuncs.com` 并不等价于 AWS 的 Bedrock API。常见迁移方案：
  - 使用 Amazon Bedrock 或 SageMaker：这些服务通常使用 AWS SigV4 签名；直接与本项目现有的“OpenAI/兼容式”调用不总是兼容。可以在 AWS 上面搭建一个兼容层（API Gateway + Lambda/Proxy），把请求转为 Bedrock/SageMaker 兼容的调用。
  - 更简单但手工的方式：在 `config/config.toml` 中把 `baseUrl` 指向你自己在 AWS 上部署的代理（例如 API Gateway 的 URL）。保持项目中对 `baseUrl` 的使用不变。

4) 凭证与 Secret 管理

- 推荐使用 AWS Secrets Manager 或 SSM Parameter Store 保存数据库凭证、OPENAI_API_KEY、第三方 API Key；在 ECS 任务定义中以 secrets 注入。

5) 网络与安全

- 建议把数据库（RDS）、Redis（Elasticache）、RabbitMQ（自管或 Amazon MQ）放入私有子网，并在 ECS 服务上配置适当的安全组。前端静态文件可部署到 S3 + CloudFront。

更多定制（如使用 EKS + Helm、CloudFormation/Terraform 自动化、使用 AWS Load Balancer）：如果需要我可以为你生成 Terraform/ECS Task Definition 模板。
