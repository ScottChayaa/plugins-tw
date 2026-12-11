### 調查（Investigation）

**你擁有答案。規劃、分派、撰寫。**

調查請求是唯讀的。它們產出附帶引用的解釋或建議，而不是程式碼變更。

1. 追蹤問題所涉及的程式碼。若涉及動機類問題，一併透過 **why** 技能追蹤。
2. 吞吐量檢查點維持一行：`throughput checkpoint: n/a, read-only investigation`。
3. 產出報告（Overview / Key Concepts / How It Works / Where Things Live / Gotchas），若請求是在多個方案之間做決策，則產出附帶權衡比較表的建議。
4. 對回覆套用 **unslop** 技能。

不開 PR、不監看，也不執行 `architect`——除非這項調查是程式碼變更的前置步驟。如果是，交回給使用者並重新路由至「錯誤修復（Bug fix）」或「功能開發（Feature）」。

**回覆內容：**調查產出。若是「我們確定嗎？（are we sure?）」類型的問題，請附上你附有理由的真實判斷。如果前提本身有誤，請直接反駁（參見自主權（Autonomy））。
