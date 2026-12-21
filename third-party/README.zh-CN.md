# 第三方致谢与来源说明

[English](README.md) · 简体中文

本仓库中改编自上游项目或引用外部规范与参考资料的 skill 列表。所有源码与许可证链接均固定到所采用的确切 commit。

## 上游来源总览

| 仓库 | 固定 Commit | 许可证 | 版权声明 |
| --- | --- | --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | [`bbadaa6`](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18) · [`6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb) | [MIT](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/LICENSE) | Copyright (c) 2026 Matt Pocock |
| [olicesx/kixparadigm](https://github.com/olicesx/kixparadigm) | [`aadd058`](https://github.com/olicesx/kixparadigm/tree/aadd058d6360f13ad842e2501d56e4417fddbd26) | [MIT](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/LICENSE) | Copyright (c) 2026 kixparadigm contributors |
| [cursor/plugins](https://github.com/cursor/plugins) (`pstack`) | [`6e5454d`](https://github.com/cursor/plugins/tree/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack) | [MIT](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/LICENSE) | Copyright (c) 2026 Lauren Tan |
| [olivierlacan/keep-a-changelog](https://github.com/olivierlacan/keep-a-changelog) | [`9f482d1`](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/source/en/1.1.0/index.html.haml) (`1.1.0`) | [MIT](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/LICENSE) | Copyright (c) 2014 Olivier Lacan |
| [semver/semver.org](https://github.com/semver/semver.org) | [`839c747`](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md) (`v2.0.0`) | [CC BY 3.0](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md#license) | 规范内声明 |
| [tw93/Kami](https://github.com/tw93/Kami) | [`3fc9837`](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/skills/kami/references/anti-patterns.md) | [MIT](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/LICENSE) | Copyright (c) 2026 Tw93 |
| [MidAutumnMoon/TaysiTsuki](https://github.com/MidAutumnMoon/TaysiTsuki) | [`770c0f6`](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/.agents/skills/writing-style/SKILL.md) | [MIT](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/LICENSE) | Copyright (c) 2021 MidAutumnMoon |

## 改编自上游的 Skill

### 规划（Planning）

| Skill | 上游源码 | 本地调整说明 |
| --- | --- | --- |
| [`grill-me`](../skills/planning/grill-me/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grill-me) | 显式入口，委托至 `grilling`；补充 `argument-hint` |
| [`grill-with-docs`](../skills/planning/grill-with-docs/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/grill-with-docs) | 显式入口，委托至 `grilling` 与 `domain-modeling`；归入 `planning/` 目录并补充 `argument-hint` |
| [`grilling`](../skills/planning/grilling/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling) | 归入 `planning/` 的通用分轮追问协议；补充问句与推荐一致约束、子代理降级、不可访谈分支转 `prototype` 与已定决策收口清单 |
| [`prototype`](../skills/planning/prototype/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/prototype) | 一次性逻辑与 UI 原型（`LOGIC.md`、`UI.md`）；归入 `planning/`，补充 `argument-hint`、反向触发边界、`file://` 安全与操作日志规则、保留查询参数与防快捷键冲突的 UI 切换器及 `prototype/<name>` 归档安全约束 |
| [`to-spec`](../skills/planning/to-spec/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-spec) | 归入 `planning/` 的对话转规格模板；补充 `argument-hint`、Fork/发布目标与标签安全检查、去凑字数的用户故事（及重构替代节）、精确约束保留与 `codebase-design` 接缝对齐 |
| [`to-tickets`](../skills/planning/to-tickets/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/to-tickets) | 归入 `planning/` 的纵向切片与 expand–contract 拆单；补充 `argument-hint`、单会话跳过与演示路径/可证伪验收标准检查、GitHub 原生子 Issue/阻塞命令与 Fork/标签安全检查 |
| [`triage`](../skills/planning/triage/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/triage) | 归入 `planning/` 的五角色 Issue/PR 分流状态机、声明核实、Agent 简报与 `.out-of-scope/` 知识库；补充 `argument-hint`、Fork/标签/状态替换与关闭评论安全、全评论读取规则、`diagnose`/`review` 边界及一致的简报与 KB 模板 |

### 工程（Engineering）

| Skill | 上游源码 | 本地调整说明 |
| --- | --- | --- |
| [`codebase-design`](../skills/engineering/codebase-design/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design) | 深模块词汇表（补全 `port`）、防过度加深护栏、依赖分类（`DEEPENING.md`）及带只读约束与降级路径的并行双方案接口探索（`DESIGN-IT-TWICE.md`） |
| [`diagnose`](../skills/engineering/diagnose/) | [`diagnosing-bugs` @ `bbadaa6`](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/diagnosing-bugs) | 重命名为 `diagnose`；新增快速通道、性能/偶发故障分支、假设证伪回环、根因闸门及多行 HITL 采集 |
| [`domain-modeling`](../skills/engineering/domain-modeling/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling) | 主动领域建模、`GLOSSARY-FORMAT.md` 与 `ADR-FORMAT.md`；扩展了既有路径优先、首次新建确认、ADR 非破坏性替代（`Superseded`）、多上下文拆分判据与可锚点标题格式 |
| [`improve-architecture`](../skills/engineering/improve-architecture/) | [`improve-codebase-architecture` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/improve-codebase-architecture) | 重命名为 `improve-architecture`；新增高频改动热点、防过度加深护栏、收口交接与 Mermaid/转义修复 |
| [`tdd`](../skills/engineering/tdd/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd)<br>[`cursor/plugins` @ `6e5454d`](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/skills/tdd/SKILL.md) | 融合纵向切片 TDD、`mock drift`（`tests.md`、`mocking.md`）与修 Bug 务实降级、护栏及 `codebase-design` 依赖分类 |

#### [`engineering/review`](../skills/engineering/review/) 来源拆解

主要提炼自 `olicesx/kixparadigm@aadd058`，并补充了 `mattpocock/skills@6634aff` 的本地 diff 与 Spec 对齐规则：

| 上游文件 | 引入到 `review` 的内容 |
| --- | --- |
| [`kixpower-review.prompt.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/prompts/kixpower-review.prompt.md) | PR 审查流程、实证门槛、审查轮次冻结、GitHub 发布事务与评论格式 |
| [`SKILL.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/skills/kixparadigm/SKILL.md) (`kixparadigm`) | 三通道独立验证、盲区视角与冻结块协议 |
| [`kixpower-reviewer.agent.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/agents/kixpower-reviewer.agent.md) | 只读观察者隔离、`claim-verification` 与 `perspective-discovery` 模式分离 |
| [`kix-review-patterns.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset-classic/memories/kix-review-patterns.md) | 参考实现移植核查与 lazy 握手死锁判定启发式 |
| [`verification-lessons.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/verification-lessons.md) | 7 轴生产配置对照、注释即假设、未消费副本、缺陷同形修复、无限黑名单与带外证据着陆 |
| [`ai-agent-practices.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/ai-agent-practices.md) | 真实约束 stub、副作用作用域校验、机械重构可逆 diff、因果倒置与 benchmark 拆层 |
| [`ai-test-pruning.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/memories/ai-test-pruning.md) | `Tests` 维度下的 AI 批量测试膨胀识别信号 |
| [`kix_settlement.v1.json`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/laya-guard/questions/kix_settlement.v1.json) | 四档证据强度分层、`scope_drift` 与 `claim_overreach` 结算核查 |
| [`code-review/SKILL.md`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/code-review/SKILL.md) (`mattpocock`) | 本地基准点与未跟踪文件 diff、Spec 与编码规范检索、三项 Spec 对齐、跳过工具已校验项与 Fowler 坏味道词汇 |

### 效率（Productivity）

| Skill | 上游源码 | 本地调整说明 |
| --- | --- | --- |
| [`handoff`](../skills/productivity/handoff/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/handoff) | 会话交接规则：时间戳快照与过期提示、结构化分段（决策原因/死胡同、已验证与未验证分离、产物指针、推荐 skill）、`0600` 临时文件命名与路径覆盖、`[REDACTED]` 脱敏与可复制启动提示 |
| [`teach`](../skills/productivity/teach/) | [`mattpocock` @ `6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/teach) | 多轮教学工作区（`MISSION`、`RESOURCES`、`LEARNING-RECORD` 模板）；同步“仅引用本次打开过的 URL”与移除孤立术语表模板，补充工作区防污染确认、会话节奏与基线校准、`file://` 安全相对路径及渲染期随机打乱的 `./assets/quiz.js` |

## 引用的外部规范与参考资料

本仓库原创 skill 中引用的外部规范、表格或章节：

| Skill | 来源 | 引用内容 |
| --- | --- | --- |
| [`release/changelog`](../skills/release/changelog/) | [keep-a-changelog `1.1.0`](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/source/en/1.1.0/index.html.haml) | 格式模板、变更条目分类、Unreleased 工作流、反模式与撤回版本规则 |
| [`release/semver`](../skills/release/semver/) | [SemVer `v2.0.0`](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md) | 版本递增规则、`0.y.z` / `1.0.0` 指南、优先级比较、弃用策略与校验正则 |
| [`productivity/writing-anti-patterns`](../skills/productivity/writing-anti-patterns/) | [Kami `anti-patterns.md`](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/skills/kami/references/anti-patterns.md)<br>[TaysiTsuki `writing-style`](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/.agents/skills/writing-style/SKILL.md) | 写作反模式速查表（内容、数据、结构、来源、语气、图表）<br>“节奏与克制”及“匹配写作者声线”章节 |
