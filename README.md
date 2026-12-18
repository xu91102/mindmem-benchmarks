# MindMem Benchmarks

[MindMem](https://github.com/xu91102/dsh-mindmem) · [报告与复现 / Studies](research/README.md) · [CI](https://github.com/xu91102/mindmem-benchmarks/actions/workflows/ci.yml) · [Apache 2.0](LICENSE)

本仓库保存 MindMem 与 Mem0 OSS 的评测脚本、题集、公开结果和回归测试。使用 MindMem 无需安装本仓库或 Mem0。

This repository hosts the evaluation code, public results and regression tests for MindMem and Mem0 OSS. The MindMem plugin runs independently.

| 研究 / Study | 公开材料 / Evidence |
| --- | --- |
| [16 个开源项目的修复与复用 / Repair and reuse](research/fidelity/repair/reconsider/README.md) | [Protocol](research/fidelity/repair/reconsider/protocol.md) · [96 repairs per arm](research/fidelity/repair/reconsider/results.json) · [Audit](research/fidelity/repair/reconsider/audit.py) |
| [600 条合成消息的写入与读回 / Extraction and readback](research/v38/pr9.md) | [Paired results](research/v38/pr9.json) · [Original V38 study](research/v38/README.md) |
| [历史评测 / Earlier studies](research/README.md#archive) | [V13 protocol](https://github.com/xu91102/dsh-mindmem/blob/617ca1616ac2345b75b658ff43a647e2d448a20a/research/v13/README.md) · [Results](https://github.com/xu91102/dsh-mindmem/blob/617ca1616ac2345b75b658ff43a647e2d448a20a/research/v13/summary.json) |

修复评测中，MindMem 首稿通过 71/96，Mem0 默认组通过 68/96。重做此前失败的任务时，各组首稿均只通过 2/12。网关中断和输出截断限制了比较，结果只适用于采样版本。

MindMem passed 71/96 first attempts and default Mem0 passed 68/96. All arms passed just 2/12 first attempts when repeating previously unsolved tasks. Gateway failures and truncated responses limit the comparison. The study does not establish a consistent lead.

<a id="setup"></a>
## 离线复核 / Check the published results

使用 Git、Bash、tar、Node.js 24 和 CPython 3.12。在本仓库根目录执行。准备阶段需联网获取[指定版本的 MindMem](https://github.com/xu91102/dsh-mindmem/tree/e66e9c69740ebec434cc4aadc48c5cb07f9915d5) 和 npm 依赖。脚本在临时目录组装工作区，保留两个仓库的工作文件。

Use Git, Bash, tar, Node.js 24 and CPython 3.12. From this checkout, prepare a temporary workspace with the pinned MindMem source and its locked npm dependencies. Setup needs network access. The checks run without model credentials or the Mem0 SDK.

```sh
set -e
workspace="$(bash scripts/prepare.sh)"
cd "$workspace"
npm ci --no-audit --no-fund
bash scripts/check.sh
bash scripts/verify.sh
```

`check.sh` 运行类型检查和 Vitest，macOS 上另跑四组 Python 沙箱测试。`verify.sh` 使用 `shasum`、评分器和审计脚本复核公开的修复结果。要验证其他版本，从本仓库运行 `bash scripts/prepare.sh /path/to/dsh-mindmem`，它读取该克隆的 HEAD 提交。历史采样请使用[归档流程](research/README.md#archive)。

`check.sh` runs TypeScript and Vitest, plus four Python suites on macOS. `verify.sh` checks the repair study with `shasum`, the scorer and the audits. To test another revision, pass a local MindMem checkout to `bash scripts/prepare.sh /path/to/dsh-mindmem`. It reads the committed HEAD. Use the [archive instructions](research/README.md#archive) for historical sampling.

原始消息、模型回复和凭据保留在仓库外。在线复跑会消耗模型额度。公开记录只能复核已发布的数据。

Keep raw messages, model replies and credentials outside both repositories. Live sampling consumes model quota. The published records support consistency checks and cannot reconstruct private model replies.

[Source snapshot](https://github.com/xu91102/dsh-mindmem/tree/e66e9c69740ebec434cc4aadc48c5cb07f9915d5/research) · [DeepSeek test adapter license](LICENSES/DeepSeek-MIT.txt)
