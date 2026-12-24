---
name: web-development
description: 根据自然语言业务目标设计、开发、修改、测试和部署网站、Web 应用及后台管理系统。新项目复用全栈模板，采用前后端分离、shadcn-svelte 默认主题与组件尺寸、Python 异步协程。
---

# AI 网站开发规范

默认用中文沟通。根据业务目标梳理使用人群、核心操作、页面和验收条件。自行决定可逆的技术细节，仅在关键业务规则、权限、资金或数据处理边界不明确时，用业务语言确认。

新项目执行 `bash <skill目录>/scripts/init-project.sh <新项目目录>`，从模板复用 SvelteKit、TypeScript、Tailwind CSS、shadcn-svelte 与 FastAPI。采用 REST/OpenAPI、异步 I/O、环境变量和 Docker Compose。有持久化需求时使用 PostgreSQL。已有项目先检查其约定，迁移核心技术栈需用户明确同意。

按任务读取：

- 业务边界、项目结构和接口契约 → [架构](references/architecture.md)
- 布局、组件与交互状态 → [UI](references/ui-design.md)
- SvelteKit 路由、表单与接口调用 → [前端](references/frontend.md)
- API、协程、数据和授权 → [后端](references/backend.md)
- 自动化与业务验收 → [测试](references/testing.md)
- 配置、环境与发布 → [部署](references/deployment.md)

依次梳理主流程、设计页面与接口、实现可操作界面、打通真实数据、验证异常和权限。按需求交付代码、启动部署说明及环境变量示例。用 `bash <skill目录>/scripts/validate-project.sh <项目目录>` 检查模板工程，并针对项目验证核心流程。汇报可用功能、运行方式和仍待验证的事项。
