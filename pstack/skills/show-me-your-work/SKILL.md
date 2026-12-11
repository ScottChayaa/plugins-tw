---
name: show-me-your-work
description: "為長時間執行或無人值守的工作保留可審查的決策軌跡：一份 TSV 日誌，每個決策一列（做什麼、為何做、證據、結果）。預設留在本機；當審查者需要這份軌跡才能信任結果時再行提交。用於 /show-me-your-work、自主或多階段執行，或人類離開後回來審查的工作。"
disable-model-invocation: true
---

# 展示你的工作過程（Show me your work）

只維護一份權威日誌。

## 格式

單一 TSV 檔案，每個決策一列。儲存格維持單行。證據是指標，不是散文。

複製 `references/decision-log-template.tsv`（標頭列）以建立乾淨的日誌。欄位如下：

- **ts.** ISO8601 時間戳記。
- **phase.** 階段或工作流。
- **decision.** 選擇或做了什麼，一行寫完。
- **why.** 用白話說明理由。若某條原則驅動了這個決定，用白話講出來，不要只貼術語標籤。
- **evidence.** 能證明它的連結或路徑：commit SHA、PR 編號、`file:line`，或產物、追蹤紀錄、截圖路徑。絕不要寫成一段話。
- **result.** 結果或條件狀態：`tests green`、`reverted`、`pixel-diff 0`、`INCONCLUSIVE`、`open`。

以下是一份白話範例，讓審查者一眼就能讀懂。

```
ts	phase	decision	why	evidence	result
2026-05-24T09:02:00Z	frame	counted the work first, about 100 components and roughly 75 hours	wanted to know the size before starting a long run	commit 3a9f1c2	found 5 things to sort out before starting
2026-05-24T09:40:00Z	harness	took screenshots of the old version before changing anything	so we can compare old against new and catch any visual change	scripts/snapshot.sh, baseline/	saved 120 reference screenshots
2026-05-24T11:15:00Z	widget	moved the widget styles over without changing how it looks	keep the change small and the result identical	commit 7c21e0a, pixel-diff 0	looks identical, tests pass
2026-05-24T12:30:00Z	widget	threw out a helper's work because its screenshots were blank	checked the real files instead of trusting its summary	worktree reset	reverted, tightened the instructions for next time
```

## 記錄一列

用你向隊友說明你做了什麼的口吻來寫每一筆紀錄。白話、具體動作、沒有 AI 腔或抽象術語（**unslop** 技能同樣適用於日誌文字）。

使用輔助腳本 `scripts/log.sh <logfile> <phase> <decision> <why> <evidence> <result>`。它會自動加上 `ts`、在首次使用時寫入標頭、清除多餘的 tab／換行，並替任何以 `=`、`+`、`-` 或 `@` 開頭的儲存格加上單引號前綴。直接用 `printf` 附加一列也可以，但如果儲存格內容來自生成文字或使用者輸入，務必同樣處理這些字元。

只記錄決策點與檢查點，不要記下每個細碎動作：選定的分岔方向、附帶驗證結果的已完成單元、附帶觸發原因的轉向或還原、浮現的阻礙、修復的關卡。若是迴圈執行，每次迭代記一列。略過瑣碎且顯而易見的步驟。

一次「run」是指單一代理對話，包含其後續回合與任何摘要。接手（pickup）、替換代理或新對話會開始一次新的 run。當一次 run 要追加到已經有資料列的日誌時，它的第一列 phase 必須是 `start`；在另一次 run 的 `start` 列之後追加的第一列也是如此。因此，在較晚回合回到日誌的 run 應先讀取最後幾列，確認期間是否有其他 run 寫入過。`start` 列要寫出它之前非本次 run 所寫入之列的 `ts` 範圍，其 evidence 則要寫明本次 run（例如其代理 ID）。不要將 phase `start` 用於其他任何用途。

## 存放位置

預設情況下，日誌屬於工作產物，不提交進版本控制。將它放在工作目錄的 `decisions.tsv`，或在多項工作同時進行時放在 `.audit/<task-slug>.tsv`，並排除在 git 之外。

只有當工作規模足夠龐大、審查者需要這份軌跡才能信任結果時，才將它提交。

## 規則

- 僅可附加（Append-only）。錯誤的決定要新增一列來取代它。絕不要編輯或刪除歷史紀錄。
- 優先採用由已提交腳本產生的證據，而非手工製作的一次性結果（**encode-lessons-in-structure** 原則技能）。

## 對照對話紀錄稽核日誌

在執行結束、交回結果前，檢查日誌是否說實話。讀取目前工作區 `agent-transcripts/` 目錄下本次 run 的對話紀錄（系統提示會提供路徑）。不要跨 `~/.cursor/projects/*/` 做 glob，那會讀到無關的私人對話。將本次 run 的每一列與實際發生的事情逐一核對。本次 run 的每段紀錄，從本次 run 的某個 `start` 列開始（若日誌由本次 run 建立，則從第一列開始），到下一次其他 run 的 `start` 列結束：

- 檢查每一列是否都對應到真實的決策或行動。
- 檢查每一列的證據是否可解析，且確實證明了該列所宣稱的內容。
- 任何影響工作方向卻未記錄的分岔、轉向或放棄的做法都是缺漏，請補記上去。

修正日誌，不要改寫歷史。稽核絕不編輯或刪除任何一列，即使是憑空捏造的列也一樣。當某一列既沒有記錄真實決策也沒有記錄真實行動，或其主張／證據有誤時，新增一列取代它，寫明實際發生了什麼並附上可解析的指標。此稽核不檢查本次 run 區段之外的列；但若本次 run 自己的工作證明其中某列有誤，就比照任何錯誤決定予以取代。

## 跨模型審查軌跡

交回結果前，使用與執行工作的模型不同供應商的模型啟動一名子代理。自我審查不能替代這一步。該子代理會閱讀稽核軌跡與本次 run 的對話紀錄，並標出使用者應該注意的事項。這不是重做工作，而是掃描次佳或具風險之處。依照 **poteto-mode** 技能的 Subagents 區段，為該工作挑選每個子代理的推理等級。

- 證據薄弱或缺失的已記錄決策。
- 在對話紀錄中被跳過或缺乏證明卻宣稱通過的驗證步驟。
- 事後看來具風險的選擇（過早決定、範圍蔓延、只遮掩症狀）。
- 使用者隨意瀏覽時容易錯過的缺漏。

任何產生軌跡的執行，其每則回覆結尾都必須附上「Attention」區段。第一行單獨寫出審查者模型（`reviewed by <model>`），接著逐條列出指向特定列或時刻的標記。「No flags」是合法的值；模型名稱則不可省略。

## 審查軌跡

從上到下閱讀、點開證據指標並抽查。GitHub 會將已提交的 TSV 渲染成表格。在終端機中可用 `column -s$'\t' -t decisions.tsv` 渲染。

## 組合使用本技能

其他技能應將其稽核軌跡導向這裡，而不要自行發明一套格式。以名稱引用本技能，並讓它全權定義格式。不要重複列出欄位定義。
