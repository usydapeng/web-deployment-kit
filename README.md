# AI 网站开发工具包

安装开发 Skill 后，直接用自然语言描述网站需求。

默认使用前后端分离，前端为 SvelteKit、TypeScript 和 shadcn-svelte，沿用官方默认主题和组件尺寸。后端采用 Python 异步 FastAPI，有数据保存需求时采用 PostgreSQL。

## 安装与更新

支持 Agent Skills 的工具可安装 [web-development](skills/web-development/SKILL.md)。以下命令需要 Git 和对应仓库的读取权限。可请 IT 协助执行一次。

```bash
git clone git@github.com:usydapeng/web-deployment-kit.git "$HOME/web-deployment-kit"
```

在 **Codex** 中使用时，将 Skill 链接到 `~/.agents/skills`。

```bash
mkdir -p ~/.agents/skills
ln -s "$HOME/web-deployment-kit/skills/web-development" ~/.agents/skills/web-development
```

在 **Pi** 中使用时，将 Skill 链接到 `~/.pi/agent/skills`。

```bash
mkdir -p ~/.pi/agent/skills
ln -s "$HOME/web-deployment-kit/skills/web-development" ~/.pi/agent/skills/web-development
```

新建会话后用自然语言描述业务目标。若工具未自动选中 Skill，请在任务中明确说「使用 web-development」。其他工具可按其文档安装整个 Skill 目录，或将本仓库提供给具备文件读取能力的 AI，并指定从 `skills/web-development/SKILL.md` 开始。

集中更新时执行 `git -C "$HOME/web-deployment-kit" pull --ff-only`，然后新建会话。已初始化项目包含创建时的规范副本，升级这些副本时需检查项目自己的约定。

## 创建并验证项目

```bash
kit="$HOME/web-deployment-kit/skills/web-development"
bash "$kit/scripts/init-project.sh" ./my-web-app
bash "$kit/scripts/validate-project.sh" ./my-web-app
cd my-web-app
docker compose up --build -d --wait
```

打开 [本地网站](http://localhost:3000)。初始页面显示 FastAPI 的实际连接状态。项目内 README 提供配置和停止方法。
