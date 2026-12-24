# 全栈网站

安装 Docker 与 Compose 后，执行 `docker compose up --build -d --wait`，打开 [本地网站](http://localhost:3000)。页面通过 SvelteKit 服务端访问 FastAPI 的 `/api/health`。停止服务用 `docker compose down`。

默认配置可直接运行。需要更改端口时，将 `.env.example` 复制为 `.env` 并修改 `WEB_PORT`。通过 HTTPS 反向代理部署时，将 `ORIGIN` 设置为实际公开地址。后端仅在 Compose 内部网络可访问。

运行 `bash .agents/skills/web-development/scripts/validate-project.sh .` 执行配置检查、前端类型检查和构建、后端测试。根据业务需求添加认证、持久化及业务流程测试。
