# Web 项目开发约定

- 保持前后端分离。前端使用 SvelteKit、TypeScript、Tailwind CSS 与 shadcn-svelte，沿用模板的官方主题及组件默认尺寸。
- 后端使用 Python、FastAPI 与异步 I/O，采用 REST/OpenAPI。需要持久化时使用 PostgreSQL。配置由环境变量提供。
- 根据用户描述梳理目标和验收条件。自行决定常规技术细节，遇到关键规则、数据范围或权限不明时，用用户熟悉的语言确认。
- 默认使用 Docker Compose，复用 BuildKit 构建缓存。交付前运行 `bash scripts/validate-project.sh .`，并验证改动影响的流程。

按任务阅读对应规范。

- [架构与接口](docs/architecture.md)
- [UI 与交互](docs/ui-design.md)
- [前端](docs/frontend.md)
- [后端](docs/backend.md)
- [测试](docs/testing.md)
- [部署与构建缓存](docs/deployment.md)
