# Web 开发模板与规范

用于创建前后端分离的 Web 项目。前端使用 SvelteKit、TypeScript 和 shadcn-svelte 的 Vega 中性主题与默认组件尺寸。后端使用 Python 异步 FastAPI，需要持久化时采用 PostgreSQL。部署使用 Docker Compose，并复用 BuildKit 构建缓存。

## 创建项目

需要 Git、Bash 和支持 BuildKit 的 Docker Compose。

```bash
git clone git@github.com:usydapeng/web-deployment-kit.git
bash web-deployment-kit/scripts/init-project.sh ./my-web-app
cd my-web-app
docker compose up --build -d --wait
```

打开 [本地网站](http://localhost:3000) 检查前后端连通性。用 AI 编程工具打开生成的项目，直接描述需求。项目自带 `AGENTS.md` 和完整规范。工具若需要手动指定项目指令，指向根目录的 `AGENTS.md`。

## 维护工具包

- `docs/` 保存开发、测试和部署规范。
- `templates/fullstack/` 保存通用前后端源码和运行配置。
- `scripts/init-project.sh` 将模板与当前规范复制到新目录。
- `scripts/validate-project.sh` 检查 Compose 配置、构建镜像并运行后端测试。

生成的项目包含创建时的规范副本。已有项目可按需合并更新后的规范。旧版 Skill 方式创建的项目仍可使用其项目内副本。
