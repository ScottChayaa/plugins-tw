### 重構（Refactoring）

**你擁有合約。結構改變，行為不變。** 與新增行為的「功能開發（Feature）」及修正行為的「錯誤修復（Bug fix）」不同。

若清理過程中暴露出缺少的功能或真正的錯誤，請將它拆分出來，先在鎖定合約的前提下讓結構性變更落地。允許重新設計，但請明確指出並路由至「功能開發（Feature）」。大型或跨切面的結構性工作屬於 **figure-it-out** 技能；本劇本適用於聚焦至中等規模的變更。

1. 先鎖定行為合約。追蹤受影響的子系統以掌握合約，接著在移動任何結構之前，撰寫特徵測試（characterization test）、快照或等價性測試框架來捕捉目前行為。若該區域沒有測試涵蓋，先寫好鎖定測試再動結構。型別檢查與 lint 不算鎖定。
2. 依 **principle-model-the-domain** 指明程式碼缺少的結構。如果形狀已經清晰且局部化，無聊的程式碼就讓它留著。重塑必須能刪除分支或無效狀態，而不是增加間接層（indirection）。
3. 指明目標形狀。說明若今天從頭建置，模組布局、型別與呼叫圖（call graph）應該長什麼樣子（**principle-foundational-thinking**、**principle-redesign-from-first-principles**）。若目標跨越函式邊界，動手搬移前先執行 **architect** 技能定形。
4. 先減後加（Subtract before you add）。在引入新形狀之前，先刪除死碼（dead code）、收合只有單一呼叫端的包裝函式、移除冗餘驗證器並清理孤立參考（**principle-subtract-before-you-add**）。只上線能達到目標形狀的最小變更（**principle-laziness-protocol**）。「說不定有用」的臆測性清理一律還原。
5. 以小步且保持行為不變的步驟推進，每一步都維持鎖定測試為綠燈。若涉及 API 重塑，在同一波中遷移所有呼叫端並刪除舊 API（**principle-migrate-callers-then-delete-legacy-apis**）。不留相容墊片（compatibility shims），不留新舊並存路徑。對照實際檔案抽查每一次更名——更名經常會默默漏掉字串、散文與反向參照中的用法。將機械式編輯委派給使用你所設定的重構模型（預設 `claude-opus-5-5-xhigh-fast`）的子代理，並給予明確範疇（檔案路徑、搬移的名稱、須維持的行為）。依「子代理（Subagents）」章節的指引，為每個子代理挑選適合該工作的推理等級。
6. 在真實產物上證明行為未變，而不是「編譯會過」（**principle-prove-it-works**）。針對較大規模的重塑，執行等價性檢查：撰寫腳本比對新舊輸出、將錄製的基準重播到新程式碼上，或透過對應的控制技能在對應介面上跑一次冒煙測試（smoke run）。
7. 確認這項變更值得保留。成功的衡量標準是降低讀者認知負擔（**principle-minimize-reader-load**）。如果 diff 沒有在任何地方降低讀者負擔，就還原它。
8. Rebase 整理成小而有序的提交：先是減法提交，接著是重塑，最後才是任何後續清理。以 **sequence-verifiable-units** 原則技能塑形，確保每一個保持行為的切片都在進入下一個之前維持綠燈。執行**開啟 PR（Opening a PR）**。

**回覆內容：**改變的結構、用來把關的鎖定測試、等價性證明、讀者負擔變化量、上線了什麼與還原了什麼。不可包含新行為。
