# 前端

- 使用 SvelteKit 与 TypeScript，按业务路由组织页面；共享组件和函数放入 `src/lib`。
- 默认通过服务端 load 和表单 action 调用后端。区分 API 不可用、输入错误和空结果，保留重试入口。给后端请求设置超时。
- 使用 `components.json` 的别名与现有 UI 源码；缺少组件时用 shadcn-svelte CLI 添加。只把用户所需的数据序列化到浏览器。
