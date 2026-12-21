# 第三方致谢与来源说明

[English](README.md) · 简体中文

本仓库中改编自上游项目或引用外部规范与资料的 skill 列表。所有源码与许可证链接均固定到所采用的确切 commit。

## 改编自上游的 Skill

改编自上游 skill 仓库的 skill。

### mattpocock/skills

> 固定于 [`bbadaa6`](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18) 与 [`6634aff`](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb) · [MIT 协议](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/LICENSE) — Copyright (c) 2026 Matt Pocock

| Skill | 上游源码 | 说明 |
| --- | --- | --- |
| [`planning/grill-me`](../skills/planning/grill-me/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/productivity/grill-me) | 分轮决策树访谈；将上游转发器替换为内联的 `grilling` 方法 |
| [`planning/grill-with-docs`](../skills/planning/grill-with-docs/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/productivity/grill-with-docs) | 决策树访谈并同步维护 `GLOSSARY.md` 与 ADR；内联了 `grilling` 和 `domain-modeling` 方法 |
| [`planning/grilling`](../skills/planning/grilling/) | [source (`6634aff`)](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/productivity/grilling) | 通用的分轮决策树追问协议（放在 `planning/` 目录下与 `grill-me` 并列） |
| [`planning/prototype`](../skills/planning/prototype/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/prototype) | 通过一次性原型验证设计问题（含 `LOGIC.md`、`UI.md`） |
| [`planning/to-spec`](../skills/planning/to-spec/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/to-spec) | 将当前对话整理为规格说明与用户故事模板；内联了 Issue Tracker 默认配置 |
| [`planning/to-tickets`](../skills/planning/to-tickets/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/to-tickets) | 带阻塞依赖的纵向切片工单与 expand-contract 重构拆解；内联了 Issue Tracker 默认配置 |
| [`planning/triage`](../skills/planning/triage/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/triage) | 五角色 Issue 状态机、声明核实、Agent 任务简报与 `.out-of-scope/` 知识库；内联了标签映射 |
| [`engineering/codebase-design`](../skills/engineering/codebase-design/) | [source (`6634aff`)](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/codebase-design) | 深模块词汇表、依赖分类（`DEEPENING.md`）与并行双方案接口探索（`DESIGN-IT-TWICE.md`） |
| [`engineering/diagnose`](../skills/engineering/diagnose/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/diagnosing-bugs) | 自 `diagnosing-bugs` 重命名；扩展了快速通道、性能/偶发故障分支、假设证伪回环、根因闸门及多行 HITL 采集 |
| [`engineering/domain-modeling`](../skills/engineering/domain-modeling/) | [source (`6634aff`)](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/domain-modeling) | 主动领域建模、`GLOSSARY.md` / `GLOSSARY-MAP.md` 规范（`GLOSSARY-FORMAT.md`）与 ADR 纪律（`ADR-FORMAT.md`） |
| [`engineering/improve-architecture`](../skills/engineering/improve-architecture/) | [source (`6634aff`)](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/improve-codebase-architecture) | 自 `improve-codebase-architecture` 重命名；基于 `codebase-design`、`grilling` 与 `domain-modeling` 进行深模块扫描、HTML 报告（`HTML-REPORT.md`）与追问，扩展了高频改动热点、防过度加深护栏、收口交接与 Mermaid/转义修复 |
| [`engineering/tdd`](../skills/engineering/tdd/) | [source (`6634aff`)](https://github.com/mattpocock/skills/tree/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/tdd) | 红-绿循环、测试接缝、反模式（含 `mock drift`）与 mock 边界（`tests.md`、`mocking.md`）；融合了 `cursor/plugins` 的修 Bug 务实降级策略与 `codebase-design` 依赖分类 |
| [`productivity/handoff`](../skills/productivity/handoff/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/productivity/handoff) | 会话交接规则：系统临时目录、推荐 skill 清单、脱敏处理与产物路径引用 |
| [`productivity/teach`](../skills/productivity/teach/) | [source](https://github.com/mattpocock/skills/tree/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/productivity/teach) | 多轮会话教学，包含任务目标、学习资源、学习记录与术语表模板 |

### olicesx/kixparadigm

> 固定于 [`aadd058`](https://github.com/olicesx/kixparadigm/tree/aadd058d6360f13ad842e2501d56e4417fddbd26) · [MIT 协议](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/LICENSE) — Copyright (c) 2026 kixparadigm contributors

| Skill | 上游文件 | 说明 |
| --- | --- | --- |
| [`engineering/review`](../skills/engineering/review/) | [`kixpower-review.prompt.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/prompts/kixpower-review.prompt.md)<br>[`SKILL.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/skills/kixparadigm/SKILL.md)<br>[`kix-review-patterns.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset-classic/memories/kix-review-patterns.md)<br>[`verification-lessons.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/verification-lessons.md)<br>[`ai-agent-practices.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/dsh/preset/memories/ai-agent-practices.md)<br>[`ai-test-pruning.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/memories/ai-test-pruning.md)<br>[`kixpower-reviewer.agent.md`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/agents/kixpower-reviewer.agent.md)<br>[`kix_settlement.v1.json`](https://github.com/olicesx/kixparadigm/blob/aadd058d6360f13ad842e2501d56e4417fddbd26/laya-guard/questions/kix_settlement.v1.json) | PR 审查流程、实证门槛、扩展盲区图谱（配置差异轴、注释即假设、未消费副本、缺陷同形修复、无限黑名单）、带外证据分层与结算规则、AI 测试膨胀与重构启发式、评论格式 |

## 引用的资料与规范

在原创 skill 中引用了上游项目的表格、章节或规范条目。

| Skill | 来源 | 引用内容 | 许可证 |
| --- | --- | --- | --- |
| [`release/changelog`](../skills/release/changelog/) | [olivierlacan/keep-a-changelog `1.1.0`](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/source/en/1.1.0/index.html.haml) | 格式模板、变更条目分类、Unreleased 工作流、反模式与撤回版本规则 | [MIT](https://github.com/olivierlacan/keep-a-changelog/blob/9f482d1ef76702fbaa49e0f2dd9087a156658b43/LICENSE)<br>Copyright (c) 2014 Olivier Lacan |
| [`release/semver`](../skills/release/semver/) | [semver/semver.org `spec/v2.0.0.md`](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md) | 版本递增规则、`0.y.z` 与 `1.0.0` 指南、优先级比较、弃用策略与校验正则 | [CC BY 3.0](https://github.com/semver/semver.org/blob/839c747aeb15078beea00dbe93a84f2c0fd39878/spec/v2.0.0.md#license)<br>规范内声明 |
| [`productivity/writing-anti-patterns`](../skills/productivity/writing-anti-patterns/) | [tw93/Kami `anti-patterns.md`](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/skills/kami/references/anti-patterns.md) | 写作反模式速查表：内容、数据、结构、来源、语气与图表 | [MIT](https://github.com/tw93/Kami/blob/3fc9837a8bc31b16865932d2b3d289609653ddbc/LICENSE)<br>Copyright (c) 2026 Tw93 |
| [`productivity/writing-anti-patterns`](../skills/productivity/writing-anti-patterns/) | [MidAutumnMoon/TaysiTsuki `writing-style/SKILL.md`](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/.agents/skills/writing-style/SKILL.md) | “节奏与克制”及“匹配写作者声线”章节 | [MIT](https://github.com/MidAutumnMoon/TaysiTsuki/blob/770c0f6e117c9faffb216f211c7aaba221468265/LICENSE)<br>Copyright (c) 2021 MidAutumnMoon |
| [`engineering/tdd`](../skills/engineering/tdd/) | [cursor/plugins `pstack/skills/tdd/SKILL.md`](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/skills/tdd/SKILL.md) | 修 Bug 回归测试流、不可行时降级策略（“宁可不加也不写烂测试”）、护栏与证据优先回报格式 | [MIT](https://github.com/cursor/plugins/blob/6e5454d3122958dd6a90e7299668a37cf2440ec3/pstack/LICENSE)<br>Copyright (c) 2026 Lauren Tan |
| [`engineering/review`](../skills/engineering/review/) | [mattpocock/skills `code-review/SKILL.md`](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/skills/engineering/code-review/SKILL.md) | 本地基准点 diff 与未跟踪文件扫描、Spec 与编码规范检索、三项 Spec 对齐核对、跳过工具已校验项规则及 Fowler 结构坏味道启发式 | [MIT](https://github.com/mattpocock/skills/blob/6634aff3416b6cd9cc6ac825ab68349096ff35eb/LICENSE)<br>Copyright (c) 2026 Matt Pocock |
