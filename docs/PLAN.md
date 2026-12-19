# KanTanPlan 开发计划 v1.0

日期：2026-12-19　｜　状态：已根据问卷回答定稿，待开工 M0

## 1. 一页纸概览

| 项 | 结论 |
|---|---|
| 产品 | KanTanPlan（中文名：勘探计划）—— 自用学习备考待办 / 计划工具 |
| 形态 | Tauri 2 桌面窗口应用（Windows 11，WebView2 159 已装） |
| 前端 | React 19 + TypeScript + Vite + Tailwind CSS v4 + Zustand |
| 后端 | Supabase（Postgres + Auth + RLS），离线优先、登录后自动同步 |
| 视觉 | 黑白灰为底 + 电光蓝点缀 + 珊瑚红警示；像素 / 二次元视觉皮（插画、角色点缀、勾选音效），不做数值养成 |
| 范围 | P0 核心功能 + 账号与云同步；P1 / P2 功能一律不进本轮 |
| 仓库 | github.com/AkiraChan86/KanTanPlan（Public） |
| 开工 | 立刻，期末周穿插推进 |

## 2. 需求决策记录

| 维度 | 你的选择 |
|---|---|
| 定位 | 自用学习备考工具（贴近期末、C++、日语、CET-6 节奏） |
| 形态 | 桌面窗口应用 |
| 桌面外壳 | Tauri 2 |
| 技术栈 | React + TS |
| 同步 | 要云同步 → 后端选 Supabase |
| 功能范围 | 只做 P0 核心（加云同步） |
| 优先级 | 高 / 中 / 低三档 |
| 新建任务 | 顶部快速输入框 + 弹窗表单，两者都要 |
| 默认首页 | 今天 |
| 完成行为 | 勾选后划线，延迟 1–2 秒淡出消失 |
| 逾期处理 | 自动滚到"今天"并标红，显示逾期天数 |
| 视觉气质 | 游戏化 / 二次元，**视觉皮为主**（像素 / 二次元插画风、角色立绘点缀、勾选音效；不做等级数值） |
| 主色 | 黑白灰 + 一个点缀色 |
| 明暗 | 浅色默认 + 暗色一键切换 |
| 布局 | 三栏：左导航 + 中列表 + 右详情 |
| 名称 | KanTanPlan |
| 仓库 | Public |
| 开工 | 现在就开工 |

## 3. 范围定义

### 3.1 P0 交付清单（冻结）

| # | 功能 | 验收口径（怎么算做完） |
|---|---|---|
| F1 | 账号 | 邮箱 + 密码注册 / 登录 / 登出；未登录也能本地使用（游客模式），登录后合并上云 |
| F2 | 任务 CRUD | 标题、备注、截止日期 + 时间（可为空）、优先级（高中低）、清单、标签（多选）；删除 3 秒内可撤销 |
| F3 | 新建入口 | 顶部一行输入框：回车即建（只填标题，其余用默认）；"详细"按钮弹窗表单补全字段 |
| F4 | 视图 | 今天 / 全部 / 已完成；按清单、按标签筛选；搜索（标题 + 备注）；排序（默认：逾期 → 截止时间 → 优先级）；按清单 / 标签 / 优先级 / 完成状态组合筛选 |
| F5 | 完成动效 | 勾选 → 划线 → 约 1.2 s 后淡出消失，列表重排有平滑过渡 |
| F6 | 逾期 | 截止时间已过且未完成的任务出现在"今天"顶部，标红并显示"逾期 N 天" |
| F7 | 三栏骨架 | 左栏：今天 / 全部 / 已完成 / 清单列表 / 标签；中栏：输入框 + 任务列表；右栏：选中任务详情编辑 |
| F8 | 主题 | 浅色默认 + 暗色一键切换，选择被记住；窗口首次打开 1280 × 800，最小 960 × 620，记住位置尺寸 |
| F9 | 快捷键 | n 聚焦新建、j/k 上下选、Enter 编辑、x 完成、1/2/3 设优先级、Del 删除、Esc 关闭，鼠标悬停或 `?` 显示速查 |
| F10 | 数据 | 本地持久化（tauri-plugin-store 写 JSON 文件）；导出 / 导入 JSON 备份（导入前校验结构，导入模式：合并或覆盖） |
| F11 | 云同步 | 本地优先：修改先落本地并进 outbox，后台推 Supabase；启动 / 修改后 2 s 防抖 / 每 30 s / 联网恢复 / 手动按钮触发拉取；状态条显示 已同步 / 同步中 / 离线 / 出错可重试 |
| F12 | 游戏化视觉皮 | 像素风图标与空状态插画、侧栏底部像素小角色（含考试周状态文案）、勾选/完成音效（可静音）、进度条式今日完成度；**不做**等级、经验、成就、宠物数值 |

### 3.2 明确不做（留到 P1+ 的池子）

重复任务、子任务 checklist、日历 / 周视图、四象限视图、看板视图、统计热力图、番茄钟、桌面通知提醒、自然语言快速添加、命令面板、等级 / 成就养成、多人协作、移动端 / 小程序、找回密码自助流程（先用密码登录，重置走 Supabase 控制台）。

## 4. 视觉与交互规格

### 4.1 色板（CSS 变量，light / dark 两套）

| Token | Light | Dark | 用途 |
|---|---|---|---|
| `--bg` | `#FAFAF9` | `#111113` | 窗口底 |
| `--panel` | `#FFFFFF` | `#18181B` | 侧栏 / 右栏 / 卡片 |
| `--border` | `#E7E5E4` | `#27272A` | 分割线、描边 |
| `--text` | `#1C1917` | `#E4E4E7` | 主文字 |
| `--muted` | `#78716C` | `#8A8A94` | 次要文字、占位 |
| `--accent` | `#2F7CFF` | `#5B9BFF` | 电光蓝：主按钮、选中、进度 |
| `--danger` | `#FF5A5F` | `#FF7A7D` | 珊瑚红：逾期、高优先级、删除 |

- 优先级配色：高 = 珊瑚红，中 = 深灰（`--text` 70%），低 = 浅灰（`--muted`）。
- 圆角 6–8 px，1 px 细边框，几乎无阴影；动效 120–180 ms ease-out。
- 字体：系统 UI 无衬线（`Segoe UI` / `Microsoft YaHei UI`）+ `tabular-nums` 等宽数字；Logo 与标题可用开源像素字体 Fusion Pixel 12px（OFL 协议，可商用），需确认体积后决定是否内置。
- 插画 / 角色：全部用内置 SVG 手绘像素角色，不引入外部版权素材；如要更精细的二次元立绘，需要你提供或另行生成。

### 4.2 三栏线框

```
┌──────────┬──────────────────────────┬────────────────────┐
│ ▣ KanTan │ [ 今天要做什么？______ ] │  任务标题（可编辑）│
│          │                          │  备注…             │
│ ● 今天 3 │ ☐ 交物理实验报告  !高     │  截止  12-20 23:59 │
│ ○ 全部 12│   ⚠ 逾期 2 天             │  优先级 高中低     │
│ ○ 已完成 │ ☐ 背日语 N3 第 12 课  !中 │  清单  ▾           │
│          │ ☐ C++ 类与对象题 5 道     │  标签  #期末 #C++  │
│ ─ 清单 ─ │                          │  ────────────      │
│ # 期末   │  [● 同步完成 12:02]      │  [删除]            │
│ # 日语   │                          │                    │
│ ─ 标签 ─ │                          │                    │
│ 像素角色 │                          │                    │
└──────────┴──────────────────────────┴────────────────────┘
```

## 5. 技术架构

### 5.1 选型

| 层 | 选择 | 理由 |
|---|---|---|
| 桌面外壳 | Tauri 2 | 体积小、内存低；前端继续用 React + TS |
| 构建 | Vite + TypeScript（strict） | 标准、快 |
| 样式 | Tailwind CSS v4 + CSS 变量 token | 三栏和主题切换全靠 token，不引组件库 |
| 状态 | Zustand（含 persist 适配层） | 轻，学习成本低 |
| 动画 | CSS transition（列表淡出 / 重排） | P0 不额外引动画库 |
| 图标 | lucide-react + 自制像素 SVG | 线性图标配像素插画 |
| 本地存储 | tauri-plugin-store（`data.json` 在 appDataDir）；浏览器 dev 环境降级 localStorage | 文件可见可备份；接口抽象成 storage adapter |
| 云 | supabase-js v2（Auth + PostgREST + RLS） | 不写服务器 |
| Rust 侧 | Tauri 官方插件 store + dialog；另加 2 个薄命令 `export_backup` / `import_backup` | 其余全在前端 |
| 测试 | Vitest（同步合并、日期、筛选排序）+ ESLint | 关键纯函数全覆盖 |
| 打包 | `tauri build` → NSIS 安装包（Win x64） | 本地打包，不依赖云构建 |

### 5.2 目录结构

```
KanTanPlan/
├─ README.md
├─ docs/PLAN.md  docs/SUPABASE_SETUP.md
├─ supabase/schema.sql
├─ .env.example  .gitignore
├─ index.html  package.json  vite.config.ts  tsconfig.json
├─ src/
│  ├─ main.tsx  App.tsx  types.ts
│  ├─ styles/        tokens.css  globals.css
│  ├─ components/    layout/(Sidebar, TaskListPane, DetailPane)  task/(TaskItem, QuickAdd, TaskFormModal)
│  │                 common/(Modal, Toast, EmptyState, PixelMascot, SyncBadge)
│  ├─ features/      tasks/  lists/  tags/  search/  auth/（逻辑 hook + 选择器）
│  ├─ store/         useAppStore.ts   persist.ts
│  ├─ sync/          syncEngine.ts  outbox.ts  merge.ts
│  ├─ lib/           supabase.ts  storage.ts  date.ts  uuid.ts  sound.ts  backup.ts
│  └─ assets/        sounds/  pixel/（SVG）
└─ src-tauri/        Cargo.toml  tauri.conf.json  capabilities/default.json  icons/
                     src/lib.rs（插件装配 + 2 个备份命令）
```

### 5.3 数据模型（本地与云端同构）

本地 `data.json` 结构：`{ version, tasks: [], lists: [], tags: [], outbox: [], lastPullAt, sessionHint }`。

**tasks**

| 字段 | 类型 | 说明 |
|---|---|---|
| id | uuid | 客户端生成（uuid v7 思路：时间有序） |
| list_id | uuid \| null | 所属清单 |
| title | text | 1–200 字 |
| note | text | 默认空串 |
| due_at | timestamptz \| null | 截止时间，空 = 无截止 |
| priority | 1 \| 2 \| 3 | 低 / 中 / 高，默认 2 |
| tag_ids | uuid[] | 标签 id 数组（不建关联表，减一张同步表；读时过滤已删标签） |
| completed_at | timestamptz \| null | null = 未完成 |
| created_at | timestamptz | 创建时间 |
| updated_at | bigint | 客户端毫秒时间戳，LWW 依据（本地保留） |
| deleted_at | timestamptz \| null | 墓碑，软删除 |

**lists**：id, name, color, position, created_at, updated_at, deleted_at。
**tags**：id, name, color, created_at, updated_at, deleted_at。
三张表都带 `user_id uuid not null references auth.users(id)`，RLS 策略为 `auth.uid() = user_id`（`using` + `with check`）；建表 SQL 见 `supabase/schema.sql`。

### 5.4 同步设计（离线优先）

- **写路径**：任意修改 → 更新 Zustand → 标记该行 `updated_at = Date.now()`，入 outbox（按表 + id 去重）→ 尽快落本地文件 → 防抖 2 s 后 push。
- **push**：把 outbox 中的行（含墓碑）`upsert` 到 Supabase；成功后从 outbox 移除；失败保留并按 5s/15s/60s 退避重试。
- **pull**：`select * from <table> where updated_at >= lastPullAt - 5000`（回看 5 s 防同毫秒漏行，合并幂等）→ 按 id 合并，`remote.updated_at > local.updated_at` 时取远端，否则保留本地；合并后 `lastPullAt = 本次最大 updated_at`。
- **触发**：登录后、应用启动、本地变更（防抖）、每 30 s 轮询、`online` 事件、点状态徽标手动同步。
- **首次登录合并**：游客模式产生的本地行 `user_id` 为空 → 全部盖上当前 uid 并入 outbox → 先 pull 再 push，冲突按 LWW。
- **已知取舍**：客户端时钟偏差会影响 LWW 归属（单用户 1–2 台设备，接受）；墓碑行永久保留（自用小数据量，接受）；不做实时 Realtime 订阅，30 s 轮询足够。
- **幂等**：本地 upsert 按 id 覆盖，重复评论同一条数据不会产生重复行。

### 5.5 关键边界

- 删除清单：清单内任务 `list_id` 置空（不删任务）。
- 删除标签：任务 `tag_ids` 中移除该 id。
- "今天"定义：`due_at` 的本地日期 ≤ 今天 23:59:59；无截止时间任务不在"今天"。
- 导入校验：JSON schema 校验失败整包拒绝并提示第几个字段有问题。
- 音效默认开，侧栏 / 设置可静音。

## 6. 里程碑与验收

### M0 环境与脚手架（先决条件）

任务：装 Rust（rustup，stable-x86_64-pc-windows-msvc）→ 装 VS Build Tools 2022（C++ 桌面开发工作负载）→ `create tauri-app`（React + TS 模板）→ 配 Tailwind v4、ESLint、Vitest → 注册 Supabase 项目、执行 `supabase/schema.sql`、关闭邮箱确认 → `.env.local` 填 URL / anon key → 跑通 `tauri dev` 空窗口。

验收：`npm run tauri dev` 弹出窗口；`npm run tauri build` 可出安装包；前端能读到 Supabase（`select 1`）；`npm test` 空用例通过。

### M1 三栏骨架 + 本地全部功能（不联网）

任务：主题 token 与浅 / 暗切换 → 三栏布局与侧栏 → 任务 CRUD / 优先级 / 截止 / 清单 / 标签 → 今天 / 全部 / 已完成与筛选搜索排序 → 快速输入框 + 弹窗表单 + 右栏详情 → 勾选淡出、逾期标红 → 本地持久化与导入导出 → 快捷键 → 像素视觉皮 v1 与音效。

验收（全部手测通过）：回车即新建且出现在列表；勾选后约 1.2 s 淡出且重排平滑；逾期任务在"今天"顶部标红且天数正确；搜索命中标题和备注；暗色切换并重启后保留；完全退出重开数据都在；导出 → 清空 → 导入还原一致；快捷键全可用；无控制台报错。

### M2 账号与云同步

任务：登录 / 注册 / 登出界面（邮箱 + 密码）→ 游客模式与登录后首次合并 → outbox + push/pull + 30 s 轮询 + 退避重试 → 同步状态徽标 → 跨设备冲突测试。

验收：A 处新建任务显示"已同步"，Supabase 表中有对应行；断网修改任务 → 联网后自动补推；清掉本地数据重新登录 → 数据全部回来；两个窗口同时登录建任务互相同步；用另一个账号查询确认看不到别人数据（RLS 生效）；`merge.ts` 单测覆盖远端更新 / 本地更新 / 墓碑 / 同毫秒边界。

### M3 视觉打磨与打包

任务：像素插画 / 侧栏角色 / 空状态定稿 → 登录页与启动窗口 → 应用图标 → 窗口位置记忆 → 安装包与版本 `v0.1.0`（打 tag）→ README 补截图与自建 Supabase 说明 → 全量回归验收。

验收：NSIS 安装包双击可装、装后可登录同步、卸载重装数据在云端不丢；README 让一个陌生人能照着把项目跑起来。

### 节奏建议

期末周以 M0、M1 为主（不需要持续在线），M2 涉及调试需要整块时间，M3 放考完。每个里程碑完成后提交、打 tag、由你在本地试用确认。

## 7. 测试与质量

- Vitest 覆盖：`sync/merge.ts`（LWW 各分支）、`sync/outbox.ts`、`lib/date.ts`（今天边界、逾期天数）、`features/tasks` 的筛选 / 排序 / 搜索、`lib/backup.ts` 校验。
- TypeScript strict；ESLint 基础规则；提交前 `npm run check`（tsc + eslint + vitest）。
- 不写 UI 快照测试，界面由你手验。

## 8. Git 规范

- 仓库：`AkiraChan86/KanTanPlan`（Public），`main` 为主干，小步提交、可直接推 main；大改动可开 `feat/xxx` 分支再合并。
- Commit：Conventional Commits + 中文正文，如 `feat: 三栏布局与侧栏导航`、`fix: 逾期天数跨天计算偏差`。
- Tag：`v0.1.0` 起每个里程碑对应一个版本。
- 许可证：MIT（待确认）。
- 密钥：`.env.local`（URL / anon key）不进仓库，仓库只放 `.env.example`；anon key 本就公开，安全靠 RLS。
- 自动部署：暂不配 GitHub Actions（桌面应用本地 `tauri build` 出包），以后需要再加。

## 9. 前置依赖与风险

| 风险 / 依赖 | 现状 | 应对 |
|---|---|---|
| Rust 工具链未装 | 本机无 rustc / cargo / rustup | M0 第一步用 rustup-init 安装，约 300 MB |
| MSVC Build Tools 未装 | 无 `VC/Tools/MSVC` | VS Build Tools 2022 "使用 C++ 的桌面开发"，数 GB，耗时最长；装不上则先退回 Electron 方案（代码 90% 可复用，仅外壳不同） |
| WebView2 | 已装 159.0.4402.55 | 无 |
| Supabase 账号 | 需要你注册（可用 GitHub 登录） | 按 `docs/SUPABASE_SETUP.md` 操作；免费项目约 7 天不动会暂停，控制台一键恢复 |
| 网络 | npm 走官方源、GitHub 走 127.0.0.1:7897 代理 | 慢的话 npm 换 npmmirror、cargo 配 rsproxy 镜像 |
| 二次元立绘素材 | 无现成素材 | 内置手绘像素 SVG；高精度立绘需你提供 |
| 同步冲突 | LWW 依赖客户端时钟 | 单用户低风险，单测覆盖合并分支 |

## 10. 默认项（未单独问你，我按此执行，不同意直接说）

1. 点缀色电光蓝 `#2F7CFF`，珊瑚红仅作警示 / 高优先级。
2. 许可证 MIT；Commit 用 Conventional Commits 中文正文。
3. 不配 CI 自动部署；数据位置 `%APPDATA%/com.kantanplan.app/data.json`。
4. 游客模式可用（未登录也能记任务），登录后合并上云。
5. 时区按系统本地时间（Asia/Shanghai），"今天"以本地 0 点切日。
