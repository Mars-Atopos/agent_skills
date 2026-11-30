---
name: skills-registry
description: 本地 skill 登记簿（不是技能，不参与触发）。登记 C:\Users\28365\.dsh\skills 下每个外部引入的 skill 的名称、作用、触发方式与来源。
disable-model-invocation: true
user-invocable: false
---

# 本地 Skill 登记簿

目录：`C:\Users\28365\.dsh\skills`　最近更新：2026-11-30

> **本文件不是 skill。** 顶部 frontmatter 的 `disable-model-invocation: true` 让它不进入模型技能目录，`user-invocable: false` 让它不出现在用户命令里。两行都不要删——删掉后本文件会被当成一个名叫 `skills-registry` 的 skill 加载。
>
> 这里只登记**放在本目录**的 skill。DSH 内置 skill 和插件自带的 skill 由安装包/插件自己维护，不写进本表。
>
> 同一套登记规则也写进了用户级全局指令 `C:\Users\28365\.dsh\AGENTS.md`（由 `@deepseek-ai/dsh-agent-instructions` 在每个新会话自动加载），这样换会话、换工作区也会遵守。**改规则时两处一起改。**

## 登记规则

每有一个 skill 放进本目录，就按下面四步登记，不要只丢文件不登记：

1. **放置**：`C:\Users\28365\.dsh\skills\<skill-name>\SKILL.md`，配套资源（guides/、references/、scripts/ 等）放在同目录下。用**目录 bundle**，不要用扁平 `<skill-name>.md`——扁平文件带不了资源。
2. **校验**：`SKILL.md` 的 frontmatter 里 `name` 必须等于目录名，`description` 决定它何时被自动触发，写清楚"做什么 + 什么时候用"。
3. **登记**：在本文件「已登记」表格追加一行，五列填全；再在「详情」里补一段，写清来源 URL、版本/commit、安装日期、依赖、体积。
4. **移除**：把状态改成 `已移除（YYYY-MM-DD）`，不要直接删行，保留历史。

## 已登记

| # | 名称 | 作用 | 触发方式 | 来源 / 版本 | 安装日期 |
|---|------|------|----------|-------------|----------|
| 1 | `modern-web-guidance` | 现代 Web 最佳实践检索：211 篇官方指南（CSS/HTML/JS/表单/可访问性/性能/安全/PWA/内置 AI/WebMCP 等），写前端代码前先查再写 | 模型自动触发：涉及模态框/对话框/popover、表格、暗色模式、锚点定位、容器查询、视图过渡、滚动动画、表单与校验、CWV（LCP/INP/CLS）、图片优化、passkey、HTML 净化、Web Components、时区日期、内置 AI、WASM 等；也可显式点名调用 | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) v1.0.2 | 2026-11-28 |
| 2 | `chrome-extensions` | Chrome 扩展开发与上架：Manifest V3 硬规则、content script / service worker / 消息传递 / 权限 / 侧边栏等 19 篇 API 参考 + 4 篇 Chrome Web Store 上架与审核材料 | 模型自动触发：提到 Chrome 扩展、browser extension、manifest.json、content script、service worker（浏览器语境）、popup、side panel、chrome.* API、declarativeNetRequest、omnibox、右键菜单、userScripts、发布扩展/商店审核/权限说明/隐私政策 | 同上（同一发布仓库的 `skills/`）v1.0.2 | 2026-11-28 |
| 3 | `open-code-review-delegate` | 阿里 Open Code Review 的「委托模式」代码评审：OCR CLI 负责确定性部分（选哪些文件、匹配哪些评审规则、给出 git diff 范围），当前 agent（DSH 自己的模型）负责实际读 diff、定位问题、按严重度出中文/英文评审意见。不需要另配 LLM key | 模型自动触发：要求 review 代码 / review PR / 审查本次改动或某个 commit / 分支对比 / diff review / 提交前自检；关键词 code review、审查、评审、看看这段改动有没有问题。手动调用须在 git 仓库内，先 `ocr delegate preview --format json` | [alibaba/open-code-review](https://github.com/alibaba/open-code-review) `skills/open-code-review-delegate`（main @ 2026-11-28），配套 CLI `ocr` v1.14.4 | 2026-11-28 |
| 4 | `brainstorming` | 动手前先把意图问清楚：一轮轮提问把模糊想法逼成可评审的规格，再分块念给你确认；设计文档落到 `docs/` | 模型自动触发："帮我做/加/改 X"、任何创造性工作（新功能、组件、文档、策划），以及在进 plan mode 之前 | obra/superpowers v7.0.2 | 2026-11-28 |
| 5 | `writing-plans` | 把已批准的设计拆成 2–5 分钟粒度的实施计划：每个任务写明确切文件路径、完整代码、验证步骤 | 模型自动触发：设计已批准、要多步实现时；任何写代码之前的计划阶段 | 同上 | 2026-11-28 |
| 6 | `executing-plans` | 在当前会话里按计划顺序自己实现（不派子 agent），最后一个分支整体评审；比 subagent 模式省钱 | 模型自动触发：用户选择行内执行，或环境没有子 agent 工具 | 同上 | 2026-11-28 |
| 7 | `subagent-driven-development` | 每个任务派一个全新子 agent 实现，两阶段评审（先规格符合性、再代码质量），问题不解决不前进 | 模型自动触发：计划里有互相独立的任务、要并行或彻底审查时 | 同上 | 2026-11-28 |
| 8 | `test-driven-development` | 强制 RED-GREEN-REFACTOR：先写失败测试并看它失败，再写最小实现并看它通过，然后提交；先于测试写的代码会被删掉重写 | 模型自动触发：写任何功能或修 bug 的实现代码之前 | 同上 | 2026-11-28 |
| 9 | `systematic-debugging` | 四阶段根因排查：复现 → 定位（二分/插桩）→ 假设与验证 → 修复；禁止猜着改 | 模型自动触发：任何 bug、测试失败、异常行为，在提出修复方案之前 | 同上 | 2026-11-28 |
| 10 | `verification-before-completion` | 宣布"完成/修好/通过"之前必须真跑验证命令并展示输出，证据先于断言 | 模型自动触发：即将声称完成、修复、通过，或准备 commit / 开 PR | 同上 | 2026-11-28 |
| 11 | `requesting-code-review` | 提交前自评审：对照计划逐项核对需求、边界、测试，输出按严重度分级的问题清单 | 模型自动触发：任务完成、实现大功能、合并前 | 同上 | 2026-11-28 |
| 12 | `receiving-code-review` | 收到评审意见后逐条核实技术依据，反对就说明理由，不做表演式认同、不盲改 | 模型自动触发：收到 review 反馈、准备按建议改代码之前 | 同上 | 2026-11-28 |
| 13 | `using-git-worktrees` | 起新分支 / 独立 worktree，跑项目初始化，确认干净测试基线后再动手 | 模型自动触发：功能工作需要与当前工作区隔离，或执行实施计划之前 | 同上 | 2026-11-28 |
| 14 | `finishing-a-development-branch` | 分支收尾：跑全量测试、给出合并 / 开 PR / 保留 / 丢弃四个选项、清理 worktree | 模型自动触发：实现完成、测试通过、要决定怎么合入时 | 同上 | 2026-11-28 |
| 15 | `dispatching-parallel-agents` | 把 2 个以上无共享状态、无先后依赖的任务并行派给多个子 agent，再汇总 | 模型自动触发：出现多个独立任务时 | 同上 | 2026-11-28 |
| 16 | `writing-skills` | 写/改/验证 skill 的方法论：结构、描述写法、如何测、常见反模式 | 模型自动触发：新建 skill、改已有 skill、部署前验证 | 同上 | 2026-11-28 |
| 17 | `diagnosing-superpowers` | 复盘跑砸的会话：读 transcript 给出逐行证据，判断哪个 skill 该触发没触发，可打包脱敏报告 | 模型自动触发：用户说"这次怎么又绕了/太慢/太贵/没按计划"，或要提 bug report；可指定历史会话 id | 同上 | 2026-11-28 |
| 18 | `using-superpowers` | 引导语本体：规定每个任务（含提问前）先查并调用相关 skill，附红旗自查表 | 会话开始 / 任何任务开始时；本机已把同等规则的映射表写进 `~/.dsh/AGENTS.md`，故通常不必再手动加载 | 同上 | 2026-11-28 |
| 19 | `hallmark` | 反「AI 味」网页设计：先用 sloplint 建立设计地板（字体对比、间距节奏、色彩、动效、图片与信任元素等硬门禁），再从 47 个主题抽签定方向、21 种版式选骨架，避免每次生成都收敛到同一套默认长相；也能给已有页面做 redesign 与 audit | 模型自动触发：要新建/设计网页、落地页、作品集、产品页等"从零做设计"的任务，或用户点名 Hallmark；**不要**在已有设计上自动使用（只在用户点名 `/hallmark redesign <path>` / `audit <path>` 时用） | [Nutlope/hallmark](https://github.com/Nutlope/hallmark) v2.0.0（MIT，main @ 2026-11-30）；官方装法 `npx skills add nutlope/hallmark -g`，本机走 codeload tar.gz | 2026-11-30 |
| 20 | `session-handoff` | 换会话/上下文快满时的证据化交接：把目标、已完成与证据、决策与理由、当前未完成动作、下一步写进项目文件；新会话按文件继续，不重做已完成部分 | 模型自动触发：准备换新会话、上下文快满、要交接给另一个 agent/人；或用户说"接着上次继续"且项目里有 handoff 文件 | [wanshuiyin/HERO-Anti-OverDefense](https://github.com/wanshuiyin/HERO-Anti-OverDefense) `skills/session-handoff`（MIT，main @ 2026-11-30） | 2026-11-30 |
| 21 | `goal-pulse` | 长任务的推进脉冲：每 30 分钟一次双语提醒，要求收齐 worker 产物、接管连续卡点、砍掉重复检查与无收益 corner case、不拿汇报代替执行 | 模型自动触发：启动/恢复一个长目标、用户明确授权长时间自主执行；命令支持 start / status / stop / pulse | 同上 `skills/goal-pulse`（附带 `scripts/goal_pulse.py`，依赖 `websockets==15.0.1`） | 2026-11-30 |

## 详情

### 1. modern-web-guidance

- **安装路径**：`C:\Users\28365\.dsh\skills\modern-web-guidance\`
- **内容**：`SKILL.md`（约 9.8 KB，规定 4 步工作流 + 使用 npx 的方式）+ `guides\` 17 个分类共 211 篇 Markdown 指南（accessibility、built-in-ai、css、forms、html、js、performance、privacy、pwa、security、ui-atoms、ui-behaviors、ui-components、user-experience、visual-design、wasm、webmcp）。合计约 2.0 MB / 212 个文件。
- **怎么用**：skill 本体不含检索逻辑，实际靠 npm CLI 现取现查（本机已实测可用，首次约 15 秒）：
  ```sh
  npx -y modern-web-guidance@latest search "modal dialog"
  npx -y modern-web-guidance@latest retrieve "dialog"
  ```
  `search` 返回 JSON（id + description），`retrieve` 返回整篇指南；SKILL.md 里把 CLI 版本钉在 `--skill-version 2026_11_16-268fb9ea`。
- **依赖**：Node ≥ 22（本机 v26.13.1 ✓）、联网、npm 可写缓存。离线时 CLI 不可用，`guides\` 里的 211 篇可当离线语料直接读。
- **注意**：`SKILL.md` 的 description 声明"所有 HTML/CSS/客户端 JS 任务必须先执行"，属于强触发 skill，做前端任务时会主动占用一轮检索。

### 2. chrome-extensions

- **安装路径**：`C:\Users\28365\.dsh\skills\chrome-extensions\`
- **内容**：`SKILL.md`（约 26 KB，Manifest V3 强制规则 + 上架流程）+ `references\extensions\` 19 篇（api-calling、auth-identity、content-scripts、context-menus、csp-sandbox、declarative-net-request、devtools、icons、media-capture、message-passing、omnibox、permissions、popup-ui、prompt-api、service-worker、side-panel、storage、tab-management、user-scripts）+ `references\webstore\` 4 篇（chromewebstore-template、privacy-policy、review-checklist、store-listing）。合计约 119 KB / 24 个文件。
- **依赖**：纯文档，无运行时依赖。
- **来源说明**：它是 Modern Web Guidance 同一个发布仓库里的第二个 skill，随安装包一起进来；不需要时可以整目录删掉并更新上表状态。

### 3. open-code-review-delegate

- **安装路径**：`C:\Users\28365\.dsh\skills\open-code-review-delegate\SKILL.md`（单文件，11.0 KB，无资源目录）。
- **配套 CLI**：`ocr`，通过 `npm install -g @alibaba-group/open-code-review` 安装（本机 1.14.4 / d4f568f7，Windows amd64）。注意 npm 11 默认拦截安装脚本，必须带 `--allow-scripts=@alibaba-group/open-code-review`，否则二进制不会下载、`ocr` 不可执行。
- **工作流**（skill 里写死的 7 步）：`ocr delegate preview --format json` 拿可评审文件清单与 ref → `ocr delegate rule --format json <paths>` 拿按规则分组的评审要点 → 按 mode 用 `git --no-pager diff/show` 取 diff → 逐文件评审并记 reviewed/skipped → 输出带 path/content/start_line/end_line/category/severity 的评论 → 按 critical/high/medium/low 分组报告并给出 coverage_rate。
- **依赖**：git ≥ 2.41（本机 2.56.0 ✓）；必须在 git 仓库目录内运行，`--repo <path>` 可改仓库根；无需 OCR 的 LLM 配置或 API key。
- **与 native 模式的区别**：本目录只装 delegate 版。native 版（`open-code-review`，同仓库 `skills/open-code-review/`，另带 `scripts/review_pr.py`）走 OCR 自带 pipeline 与自带模型，需要在 OCR 侧配 provider/key（`ocr config provider`、`ocr config model`），未安装。
- **坑**：`--format` 需要 ocr ≥ 1.9.0（本机满足）；delegate 模式不跑 OCR 的 agent/定位/反思模块，评审质量取决于宿主模型。

### 4. superpowers 套件（15 个 skill，编号 4–18）

- **安装路径**：`C:\Users\28365\.dsh\skills\<skill-name>\`，15 个独立目录：`brainstorming`、`writing-plans`、`executing-plans`、`subagent-driven-development`、`test-driven-development`、`systematic-debugging`、`verification-before-completion`、`requesting-code-review`、`receiving-code-review`、`using-git-worktrees`、`finishing-a-development-branch`、`dispatching-parallel-agents`、`writing-skills`、`diagnosing-superpowers`、`using-superpowers`。合计 79 个文件 / 约 424 KB，`brainstorming`、`systematic-debugging`、`writing-skills`、`subagent-driven-development` 等带 `references\` 子目录与模板。
- **来源**：[obra/superpowers](https://github.com/obra/superpowers) v7.0.2（MIT），main @ 2026-11-28，从 `skills/` 整体拷入，frontmatter 的 name 与目录名逐一校验通过。
- **为什么没有 hooks**：上游靠 `.claude-plugin` + `hooks/hooks.json` 的 SessionStart hook（`hooks/session-start`）在开会话时注入 `using-superpowers`。DSH 不跑 Claude Code 的 hook 协议，所以**引导语改由 `C:\Users\28365\.dsh\AGENTS.md` 的「Superpowers」一节承担**（任务开始时先查 skill + 场景到 skill 的映射表）。删掉那一节，skill 仍可用但不会主动触发。
- **跨 harness 差异**：skill 正文里出现的 `Task` / `TodoWrite` / `Skill` 等工具名，在本机对应 `subagent` / `todo_write` / `skill`；`superpowers:xxx` 前缀的引用按裸名 `xxx` 处理。其它未受影响。
- **更新方式**：重新拉 `https://codeload.github.com/obra/superpowers/tar.gz/refs/heads/main`，覆盖同名目录，并在上表「来源 / 版本」列改新版本号。

### 5. hallmark

- **安装路径**：`C:\Users\28365\.dsh\skills\hallmark\`，187 个文件 / 7.08 MB。
- **内容**：`SKILL.md`（18.2 KB，5 步工作流 + 硬门禁清单）、`references\` 25 篇专题（gates 39 KB 是门禁总表，其余含 craft/flow/layout/macrostructures/imagery/fonts/patterns/microinteractions/dark-mode/data-viz/export-formats/redesign 等）、`references\genres\` 4 个流派、`references\macrostructures\` 21 种页面骨架、`references\themes\` 47 套主题（每套 .md 规范 + .jpg 预览，另有 `index.json` 索引）、`scripts\` 11 个 Node 脚本。
- **核心脚本**（本机 Node v26 可跑）：
  - `node <skill>\scripts\sloplint.mjs <文件> --render [--genre <流派>] [--stage hero]`：渲染并打分，输出 FAIL（必须修）/ REFLEX（默认修，可写明理由豁免）；
  - `node <skill>\scripts\theme.mjs deal --genre <流派> --prompt "<需求>"`：抽签定方向（版式、hero 姿态、导航、页脚、首屏内容），避免连续两次生成同一套；
  - `node <skill>\scripts\theme.mjs scaffold <主题 slug>`：写出 `tokens.css` + `base.css` 与骨架；
  - `theme.mjs photos "<题材>" --theme <slug>`：取主题化的图库照片；`theme.mjs log --entry '<json>'`：把本次构建记进 `.hallmark/log.json`（抽签轮换与去重靠它）；
  - `capture.mjs`：抓真实产品截图；`refcheck.mjs`：核对引用。
- **用法**：直接说"做个 XX 网站/落地页"，skill 自动触发；也可 `/hallmark` 显式调用；对已有设计只在点名时用 `/hallmark redesign <路径>` 或 `audit <路径>`。
- **依赖**：Node（跑门禁与抽签）、可选 `TOGETHER_API_KEY`（仅用它的图像合成能力时需要）；无网络也能用，但图库照片与品牌资料会退化。
- **注意**：它自带 `.claude-plugin`、`install-hook.mjs`、`lint-hook.mjs` 等 Claude Code 专用件，本机没用，只取 `skills\hallmark\`。

### 6. session-handoff

- **安装路径**：`C:\Users\28365\.dsh\skills\session-handoff\`（`SKILL.md` 15.2 KB + `README.md` 3.8 KB）。
- **工作流**：换成新会话前，把「目标 / 已完成并带证据 / 决策与理由 / 正在进行的具体动作 / 下一步」写进项目文件（如 `docs/HANDOFF.md` 或项目既有恢复笔记）；新会话先读该文件 + 核验当前产物，再接着干，不重做已验证部分。
- **依赖**：无，纯文件操作。

### 7. goal-pulse

- **安装路径**：`C:\Users\28365\.dsh\skills\goal-pulse\`（`SKILL.md` 6.1 KB、`README.md` 11.8 KB、`references\claude-code.md` 13.3 KB、`scripts\goal_pulse.py` 15.7 KB、`requirements.txt`）。合计 47 KB。
- **上游形态**：Codex 用 Python 监听器（`goal_pulse.py`，依赖 `websockets==15.0.1`，通过 Codex app-server 注入提醒）；Claude Code 用原生 cron / `/loop`。**DSH 两者都没有**，所以在本机只能当"提醒文案 + 执行纪律"用：需要定时就用 `schedule_create` 或 `daily.ps1` 这类外部调度，把提醒文本发给自己。
- **提醒内容**（双语，30 分钟一次）：以最快有效速度推进当前目标，禁止磨洋工/拿计划与汇报代替执行；worker 一交付完整产物就立刻读取核验并推进下一授权步骤；同一卡点连续两轮无实质进展，主代理接管或重拆，同时推进其它独立任务；复用已有成果、砍掉重复检查与无收益 corner case；不得降低目标与验收标准。

### 8. HERO 范围约束（不是 skill，落在全局指令里）

- **形态**：它不是 skill，而是「粘贴进 agent 配置的契约」。已把中文契约写进 `C:\Users\28365\.dsh\AGENTS.md` 的「HERO 范围约束」一节，每个新会话自动加载，因此**不需要也不应该再复制成一个 skill 目录**。
- **本地留存副本**：`D:\Apps\HERO\`（22 文件 / 4.7 MB）：`RULES.md`（完整英文契约 + 中文对照 + 短版 + 边界讨论）、`README_CN.md`、`cases\`（行为案例库，14 个案例 + 索引，用来在 agent 争辩时贴回原例）、`hosts\README.md`（各 harness 贴哪）、`examples\`（别人项目的 AGENTS.md 改法，仅供参考）。
- **何时查案例**：agent 坚持要加哈希/边界/脚手架、你判断它过度防御时，从 `cases\README.md` 找同类行为，把"当时要求什么、它做了什么、为什么不划算、合理做法是什么"贴回去。
- **配套 skill**：`session-handoff`（连续性）、`goal-pulse`（推进力）已单列在上表；HERO 本体只占全局指令一节。



## 附：本目录之外的 skill

DSH 内置 6 个（`dsh-doc`、`diagnose-windows-sandbox-acl`、`office`、`office-docx`、`office-pptx`、`office-xlsx`，打包在 asar 内）和插件提供的 3 个（`dsh-diff-approval-annotate`、`dsh-diff-approval-comment`，来自 dsh-diff-approval 插件；`mem-search`，来自 claude-mem 插件的 `@claude-mem/dsh` 包）都不在本目录，由程序自己管理，**不要**抄到本目录来登记。

### 附注：claude-mem（跨会话记忆，2026-11-29 安装）

- 形态：**插件**（`@claude-mem/dsh` 17.0.2，装在活动 profile `desktop` 的 pnpm 工作区，源目录 `D:\Apps\claude-mem\dsh-plugin`），不是本目录的 skill。它向会话注入 5 个工具 `mem_search` / `mem_timeline` / `mem_get_observations` / `mem_save` / `mem_context` 与 `mem-search` skill。
- 运行时：Bun 1.4.5 + uv 0.13.7 + SQLite/Chroma，数据在 `C:\Users\28365\.claude-mem\`，worker 在 `http://127.0.0.1:37702`（viewer 路径 `/viewer`）。
- 观察者模型：provider=`openai-compatible`，走 DeepSeek（`https://api.deepseek.com/v1` + `deepseek-chat`），消耗用户的 DeepSeek 余额。
- 采集方式：worker 监视 `C:\Users\28365\.dsh\sessions` 下的会话日志（`C:\Users\28365\.claude-mem\transcript-watch.json`，`managedBy: claude-mem`），与 profile 无关；`turn/end` 时总结一次。
