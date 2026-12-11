### 開啟 PR（Opening a PR）

於所有其他劇本結束時呼叫。

在從主幹切出的 git worktree 中工作，並將無關的工作排除在外。Rebase 整理成小而可落地的提交。在提交前，對 diff 執行來自 `cursor-team-kit` 的 `/deslop`。

標題：`type(scope): subject`，當某個實際符號承載該變更時請直接指名它。內文：一份 40 行以內的一分鐘簡報，依序使用下列 `##` 標題並省略空白章節：`## Why`、`## What changed`、`## Scope`、`## Tradeoffs`（僅列出審查者否則會發問的已駁回替代方案）、`## Blast Radius`、`## Verification`。

以基底分支堆疊後續追蹤的 PR。透過本次執行的 PR 工具並帶入 `draft: false` 以可審查狀態開啟 PR。若無該工具，則使用不帶 `--draft` 的 `gh pr create`，或在 Origin 的 CLI 能解析儲存庫時使用 `origin pr create --status open`。開啟 PR 並不會啟動監看（babysit）。
