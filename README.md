# agent_skills

个人 **Agent Skills** 集合：每个技能是一个独立目录，目录内放 `SKILL.md`（YAML frontmatter 必须有 `name`、`description`），可附带 `references/`、`scripts/` 等资源。

同一份内容可以挂给不同 agent 框架使用（DeepSeek Harness、Claude Code、以及遵循 Agent Skills 约定的其它工具），不必各维护一份。

## 目录结构

```
skills/
  <skill-name>/
    SKILL.md            # 必需：name 必须等于目录名
    references/ ...     # 可选：按需加载的资料
    scripts/ ...        # 可选：可执行脚本
  SKILLS-REGISTRY.md    # 登记簿：名称 / 作用 / 触发方式 / 来源·版本 / 安装日期
scripts/
  link.ps1              # 把 skills/ 挂到各框架的 skill 目录（junction 或复制）
```

## 挂载到各框架

`link.ps1` 用目录联接（junction）把本仓库的 `skills/` 挂到目标位置，改动一处、多处生效：

```powershell
# DeepSeek Harness（默认）
powershell -ExecutionPolicy Bypass -File scripts\link.ps1 -Target dsh

# Claude Code
powershell -ExecutionPolicy Bypass -File scripts\link.ps1 -Target claude

# 通用 Agent Skills 目录（~/.agents/skills）
powershell -ExecutionPolicy Bypass -File scripts\link.ps1 -Target agents

# 只是复制一份（不适合同步维护）
powershell -ExecutionPolicy Bypass -File scripts\link.ps1 -Target dsh -Copy
```

对应的真实路径：

| Target | 路径 |
|---|---|
| `dsh` | `%USERPROFILE%\.dsh\skills` |
| `claude` | `%USERPROFILE%\.claude\skills` |
| `agents` | `%USERPROFILE%\.agents\skills` |

不想用脚本时，手动一条命令即可：

```powershell
cmd /c mklink /J "%USERPROFILE%\.dsh\skills" "D:\Apps\agent-skills\skills"
```

> 目录会被 agent 框架监视，改完即热加载，不需要重启。

### 本机现状（2026-11-30 起）

`~/.dsh/skills` 仍是真实目录，里面 21 个**子目录各自**是指向本仓库 `skills\<name>` 的目录联接（junction）。之所以不是整目录联接：DSH 的 skill 监视器占着 `~/.dsh/skills` 这个根目录，整目录替换会被系统拒绝（`对路径 … 的访问被拒绝`），而子目录可以正常改名、联接。

效果一样：在 `~/.dsh/skills\<skill>\...` 里改文件，改的就是仓库里那份；`git -C D:\Apps\agent-skills status` 直接看到改动。

登记簿只在仓库里保留一份：`skills\SKILLS-REGISTRY.md`（DSH 根目录不再放第二份，避免两边不同步）。

## 新增一个 skill

1. 建目录 `skills/<skill-name>/`，放入 `SKILL.md` 与所需资源。
2. 校验 frontmatter：`name` 必须等于目录名，`description` 写清「什么任务该用它」。
3. 在 `skills/SKILLS-REGISTRY.md` 的「已登记」表格追加一行：名称 / 作用 / 触发方式 / 来源·版本 / 安装日期。
4. 需要额外说明（依赖、脚本、限制）时，在登记簿「详情」里补一小节。
5. 移除技能时删目录，并把该行改成「已移除（YYYY-MM-DD）」，保留历史。

## 兼容性说明

- **工具名差异**：部分技能正文写的是 Claude Code 的工具名（`Task`、`TodoWrite`、`Skill`）。在 DeepSeek Harness 中对应 `subagent`、`todo_write`、`skill`；`superpowers:xxx` 这类前缀按裸名处理即可。
- **依赖特定框架的技能**：`goal-pulse` 需要 Codex app-server 或 Claude Code 原生 cron；`session-handoff` 的自动部分依赖对应框架的会话机制。其它框架里按各自的定时/会话能力替换。
- **登记簿不是技能**：`SKILLS-REGISTRY.md` 位于 `skills/` 顶层，可能被某些框架当作扁平技能解析。它在 frontmatter 里带 `disable-model-invocation: true` 与 `user-invocable: false`（DeepSeek Harness 会据此跳过）；换框架使用时若被误加载，把它移到子目录或删除 frontmatter 之外的守门字段。
- **体量**：仓库约 9 MB，其中 `hallmark`（47 套主题图）、`modern-web-guidance`（211 篇指南）、`chrome-extensions` 占大头。

## 技能来源

| Skill | 上游 | 版本 / 许可 |
|---|---|---|
| `modern-web-guidance`、`chrome-extensions` | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) | v1.0.2 · Apache-2.0 |
| superpowers 系列（15 个） | [obra/superpowers](https://github.com/obra/superpowers) | v7.0.2 · MIT |
| `hallmark` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | v2.0.0 · MIT |
| `open-code-review-delegate` | [alibaba/open-code-review](https://github.com/alibaba/open-code-review) | ocr v1.14.4 · Apache-2.0 |
| `session-handoff`、`goal-pulse` | [wanshuiyin/HERO-Anti-OverDefense](https://github.com/wanshuiyin/HERO-Anti-OverDefense) | MIT |

版权归各上游作者；本仓库只做汇聚与统一登记。各目录内的 `LICENSE` / `NOTICE` 请原样保留。
