---
name: figure-it-out
description: "當沒有更窄的既有劇本適用時，設計一套可稽核的工作劇本：大型遷移、具野心的多部分變更，或需要人類暫離後回來審查的工作。會依任務調整嚴謹度、執行假設驗證迴圈，並記錄決策軌跡。用於 /figure-it-out 或「figure it out」。"
disable-model-invocation: true
---

# Figure it out

當任務不符合任何現有劇本時，自己設計一套。在寫任何程式碼之前，首要交付物就是工作流本身：一系列依任務規模調整嚴謹度、運用科學方法、並留下讓暫離後回來的人類能夠稽核之決策軌跡的階段。

## Start

建立一個待辦清單，第一項是閱讀 **poteto-mode** skill 的 Principles 章節，然後把以下各階段加入待辦。

## Phase A: Frame

先紮根現況，再做承諾。在你能夠清楚說出以下三點之前，不要開始執行：

- 完成的定義，以可證偽的述詞（falsifiable predicate）表示（見 **prove-it-works** 原則 skill）。
- 量化的範圍：粗估的單位與工作量，以及紮根調查所浮現的阻礙。
- 嚴謹度等級，預設偏高。單向門決策與高影響半徑的改動給予更高嚴謹度；可逆的低風險步驟給予較低嚴謹度。嚴謹度靠的是關卡與產出物，而不是「再努力一點」。

在投入長時間執行之前，先呈現框定結果與權衡取捨。可逆的工作可以直接推進（見 **never-block-on-the-human** 原則 skill），但數小時等級的執行值得設一個檢查點。

## Phase B: Design the workflow

拆解成原子化、可獨立落地的單元。把風險最高的未知排在最前面。腳手架與驗證機制要排在功能之前（見 **foundational-thinking** 原則 skill）。

- 在動工前先建好驗證框架，並從變更前的狀態擷取基準線，讓檢查結果呈現為「舊值 vs 新值」。
- 面對單向門的設計決策，執行 **architect** skill（它會呼叫 **arena**）。形狀已經明確的機械式工作則跳過；對已拍板的設計再跑第二次 arena 屬於過度設計（見 **laziness-protocol** 原則 skill）。
- 決定哪些部分要扇出平行處理。只在接縫處平行化，並給每個 worker 各自的 worktree 或分支（見 **separate-before-serializing-shared-state** 原則 skill）。不要過度扇出。依 **poteto-mode** skill 的 Subagents 章節，依工作性質為每個子代理選擇推理等級。
- 把設計好的階段清單寫下來。這份清單就是人類要審查的對象。

接著執行該設計。把其中的步驟作為具體項目加入待辦清單，放在 Phase C 與 Phase D 之間。每一步都遵守 Phase C 的迴圈紀律，並把 Phase D 的紀錄穿插其中——每落地一步就寫一行，不要留到最後才補寫整條軌跡。

## Phase C: Run the loop

每個單元都是一場實驗。先陳述假設、做出最小改動、在真實成品上對照述詞量測；有推進就保留，沒推進就還原。套用 **sequence-verifiable-units** 原則 skill，每個單元驗證完才開始下一個，不要把檢查全部堆到最後一起做。

- 驗證必須直接檢視成品，絕不採信自我回報。當某件事通過得太輕鬆時，先懷疑觀察方法，再懷疑系統本身。
- 為委派出去的工作配上一位評審。如果 worker 鑽了關卡漏洞，重置並強化契約；如果是關卡本身寫錯，獨立開一個變更修好關卡，而不要繞過它。
- 判定結果只有三種：VERIFIED、NOT VERIFIED 或 INCONCLUSIVE。INCONCLUSIVE 不算通過。不要隱藏負面結果。

## Phase D: Keep the audit trail

透過 **show-me-your-work** skill 記錄整次執行。figure-it-out 處理的工作通常具足夠野心，值得把軌跡一併 commit，讓審查者能在 PR 裡直接閱讀。軌跡加上 diff，才是讓人類回來後能信任這份成果的關鍵。

## Phase E: Verify and hand back

在真實產品上（而不只是在驗證框架裡）對照 Phase A 的述詞檢驗整體結果。把任何重複出現的修正編碼成關卡、lint 規則、檢查或腳本（見 **encode-lessons-in-structure** 原則 skill）。

**回覆內容：**你設計的劇本、嚴謹度等級與原因、決策軌跡檔案路徑、已對照述詞驗證通過的項目，以及仍未解決的事項。
