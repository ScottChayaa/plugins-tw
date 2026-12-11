### 效能問題（Perf issue）

**你擁有量測敘事。規劃、審查、驗證數字。** 讓每一個修復都綁定到量測數據，不要用讀原始碼代替量測。

1. 透過對應的控制技能擷取基準追蹤（baseline trace）。用 **benchmark-checklist** 技能檢視基準以及後續每一個數字。
2. 追蹤程式碼以讓假設有所依據。沒有實際跑過之前，不要宣稱效能上限。
   依序嘗試效能準則，從成本最低的開始：
   1. 不要做（Don't do it）。與其把工作變便宜，不如直接停掉沒人使用其結果的工作。
   2. 做，但不要再做一次（Do it, but don't do it again）。
   3. 少做一點（Do it less）。
   4. 晚點再做（Do it later）。
   5. 在沒人注意時做（Do it when they're not looking）。
   6. 並行地做（Do it concurrently）。
   7. 用更便宜的方式做（Do it cheaper）。

   當較前面的準則已經達標時就停止。
3. 依據追蹤結果規劃修復。若改動跨越函式邊界，先執行 `architect`。將實作委派給使用你所設定的效能問題模型（預設 `claude-opus-5-5-xhigh-fast`）的子代理。依「子代理（Subagents）」章節的指引，為每個子代理挑選適合該工作的推理等級。審查 diff，並擷取修復後的追蹤（post-fix trace）。
   套用 **sequence-verifiable-units** 原則技能，在嘗試下一個改動前先驗證目前這一次。
4. 解析並比對產物（將 JSON 轉成 sqlite、做 diff）。「無定論（Inconclusive）」或錯誤介面都不算通過，請明確標記。
5. 在 PR 中引用量測數據。
6. 執行**開啟 PR（Opening a PR）**。

若目標是針對某項指標進行持續性的迭代優化，而非一次性修復，請改用「爬山優化（Hillclimb）」劇本（`playbooks/hillclimb.md`）。

**回覆內容：**基準數值、修復後數值、變化量（delta）、產物路徑。
