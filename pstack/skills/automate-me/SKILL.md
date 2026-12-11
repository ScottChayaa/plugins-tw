---
name: automate-me
description: "用於「automate me」、「建立/更新/刷新我的 -mode skill」、「把我的偏好或工作風格轉成/捕捉成 skill」，或希望代理遵循使用者工作方式的情況。透過 create-skill + unslop 草擬或修訂個人 -mode skill，並可選擇從近期對話紀錄萃取最新證據。"
disable-model-invocation: true
---

# Automate me

一套引導式流程，用來把使用者的工作慣例轉成代理會遵循的 skill。產出是為他們量身打造的單一 `-mode` skill（例如 `jay-mode`、`priya-mode`）。

這個 skill 協同編排了另外三個環節：內聯的歷史挖掘步驟（見步驟 1）、Cursor 內建的 `create-skill`（撰寫），以及 **unslop** skill（文字紀律）。它負責安排順序，而不是取代它們。

## Flow

### 0. 檢查是否已有現存 skill

遞迴尋找符合使用者代稱（handle）的 `.cursor/skills/**/*-mode/SKILL.md` 與 `~/.cursor/skills/*-mode/SKILL.md`。模式 skill 可能放在個人分類目錄（`.cursor/skills/<handle>/`）底下，不一定在頂層。如果已經存在，請用 `AskQuestion` 確認意圖（除非對方已經說了「更新我的 skill」或類似語句）：

- 更新現有 skill（重複執行時的預設選項）
- 重新開始（少見，動手前先問清楚原因）

更新模式會改變後續流程：
- 步驟 1 只挖掘自該 skill 上次編輯以來的歷史紀錄（`git log -1 --format=%cI <path>`）。
- 步驟 2 詢問有哪些改變或遺漏，而不是從零開始問要捕捉什麼。
- 步驟 4 原地編輯既有檔案。保留使用者未推翻的章節、依新證據修訂相關章節，只在出現真正的新規則時才新增章節。

### 1. 挖掘他們的歷史紀錄

在扇出（fan out）之前，先定位目前工作區的對話紀錄。系統提示詞會指名該工作區的 `agent-transcripts/` 目錄，只使用該路徑。不要跨 `~/.cursor/projects/*/` 做 glob，那會跨越工作區邊界並讀到無關專案的私人對話。

在該範圍內檢視近期的代理對話以找出重複出現的模式。派出多個平行的子代理處理不同切片的歷史紀錄（例如最近 2-4 週，切成 3 個切片讓每份都有足夠素材）。依 **poteto-mode** skill 的 Subagents 章節，依工作性質為每個子代理選擇推理等級。每個切片挖掘子代理只讀取父層提供的工作區範圍路徑下的對話紀錄，尋找以下訊號，並回傳一份附帶證據指標的簡短結構化模式清單。預設值得追蹤的訊號包括：

- 回覆偏好（長度、語氣、格式、「講簡單點」這類修正）
- 委派習慣（子代理、模型、專用工作流、平行化）
- 驗證姿態（「完成」的定義、單元測試對比實機重現、審查者）
- 程式碼與文字紀律（風格、常引用的原則、lint/格式化工具）
- 流程慣例（worktree、commit、PR、審查/合併工具）
- 後設偏好（做到一半先修 skill、主動提議新 skill）

在把某個訊號提升為規則之前，先跨切片交叉比對。在 2 個以上切片出現的模式屬於高信心度；單獨出現一次的訊號偏弱，通常應該捨棄。

### 2. 直接詢問使用者

歷史挖掘會漏掉尚未出現過的意圖。請使用 `AskQuestion` 工具（結構化多選題），不要叫使用者從零開始打字。

題型：一到兩題，每題 4-6 個選項，分類題使用 `allow_multiple: true`。從寬泛問題開始（「哪些領域最重要？」），再針對選中的領域追問具體選項。在結構化問答結束後，用一個自由作答的聊天問題補抓選項漏掉的部分。

不要一次丟出 20 個問題。

### 3. 將發現分群

把整合後的訊號歸類成幾個章節。常見章節（只使用適用的部分）：

- **Response style**：長度、語氣、格式。
- **Autonomy**：不詢問就自行執行的程度、MCP 工具使用方式。
- **Understand first**：界定範圍或調查變更時會先叫出哪些 skill。
- **Subagents**：預設做法、平行化、模型與任務配對、專用工作流。
- **Prose / code discipline**：原則、lint 工具、風格指南。
- **Review and verify**：重現姿態、驗證 skill、實測工具。
- **Process**：git worktree、commit、PR、審查/合併工具。
- **Skills**：撰寫 skill 的習慣、先修 skill 再做事、提議新 skill。

**poteto-mode** skill 展示了應有的形狀。讀它來掌握顆粒度，不要複製它的內容——使用者的規則和 poteto-mode 不一樣。

### 4. 草擬 skill

使用 Cursor 內建的 `create-skill` skill 來撰寫這個 skill。放置與格式：

- 路徑：保留現有 mode skill 的分類目錄。若是新的 mode，當 repo 已為該代稱建立個人分類目錄時，放在 `.cursor/skills/<handle>/<handle>-mode/SKILL.md`；否則預設放在專案內的 `.cursor/skills/<handle>-mode/SKILL.md`（若使用者偏好個人 skill，則放在 `~/.cursor/skills/<handle>-mode/`）。
- 代稱（Handle）：使用者的名字或自選識別代稱。
- Frontmatter `description`：以他們的名字 + `/<handle>-mode` + 「依他們的風格工作」來觸發，不要用「寫程式」或「審查 PR」這類泛用關鍵字。
- Frontmatter 格式：遵循 `create-skill` 的 YAML 規則。保持 `description` 為單一 YAML 純量（scalar）；當標點或換行需要時，用雙引號包住，或使用 `description: >-` 搭配縮排續行。
- Frontmatter 預設加上 `disable-model-invocation: true`。只有在使用者明確要求自己的模式套用到每一輪對話時才移除。

### 5. 反覆打磨文字

對每一行套用 **unslop** skill 與 `create-skill` 的寫作指引。

把草稿給使用者看並收取回饋，預期會來回修改多輪。毫不留情地刪減——一個 mode skill 不是操作手冊。

### 6. 交付上線

在從 main 分出的 worktree 中作業。提交 commit 並開立 PR，不要直接 push 到 main。

## Guardrails

- **不要對單一對話過度擬合。** 只說過一次、又在別處自相矛盾的偏好是雜訊。必須出現多次實例才將其定為規則。
- **不要耍聰明。** 重述其他 skill 的內容、發明比喻，或為代理讀者寫「充滿詩意」的文字只會徒增成本沒有好處。保持具可操作性。
- **用引用，不要內聯。** 使用者依賴的其他 skill 應以路徑引用呈現，不要貼上節錄文字；他們在別處維護的任何原則文件亦同。
- **章節保持精簡。** 只有當使用者在某個領域有具體、非預設的規則時才新增章節。「清楚溝通」不算一個章節；「短段落。比較選項時用表格。只有項目真正平行時才用條列。」才算。
- **慣例稱呼保持通用。** 在祈使句中使用「the user」或「the human」（使用者／人類），不要寫作者的名字。
- **不要強求對稱。** 如果使用者沒有值得寫下來的流程規則，就整個略過 Process 章節。

## Evaluation

`-mode` skill 是主觀產出，像 `create-skill` 那樣的測試/迭代基準迴圈在這裡沒有用。直接和使用者做體感檢查（vibe-check）：讀起來像他們嗎？有沒有漏掉什麼？確認後就交付。

只有在實務上發現這個 skill 的觸發準確度出了問題時，才去跑描述最佳化迴圈。

## When not to use

- 使用者想要的是任務專用的 skill（而非工作慣例）：單獨用 `create-skill` 即可，不需要挖掘歷史。
- 使用者想捕捉的是單一窄範圍的工作流（例如「我怎麼寫 commit 訊息」）：那是一般 skill，不是 mode skill。
