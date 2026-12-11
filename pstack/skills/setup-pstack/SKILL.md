---
name: setup-pstack
description: 設定 pstack 每個角色使用的模型與推理預算。偵測你可用的模型，並寫入一份一律套用的規則以覆寫技能預設值。用於 /setup-pstack、「configure pstack models」、「pstack budget」，或變更 pstack 的模型選擇時。
---

# 設定 pstack（Setup pstack）

寫入 `~/.cursor/rules/pstack-models.mdc`，這是一份一律套用（always-applied）的規則，用來設定 pstack 每個角色使用的模型。

## 步驟

### 1. 偵測可用模型

列舉你在本次會話中可以傳遞給 `Task` 子代理的模型 slug。這是最可靠的來源。如果 Cursor 另有提供可列出使用者有權使用之模型的 API 或 CLI，為了完整性請優先使用它。若完全無法偵測到任何模型，請使用者貼上他們有權使用的 slug。絕不要寫入你未確認可用的真實 slug。別名 `inherit-parent` 與 `auto` 永遠有效，即使它們不會出現在偵測到的 slug 中。

### 2. 載入目前狀態

預設的角色對模型對應表，就是下方步驟 5 所示的規則格式。如果 `~/.cursor/rules/pstack-models.mdc` 已經存在，請讀取它並將其 `# budget` 行與各角色值視為目前選擇。否則從那些預設值開始。若某行的角色不在步驟 5 中（例如 `hardest tasks`、`architect runners`、`reflect tooling` 或 `why investigators`），代表它來自已退役的角色，直接移除它。

較舊的預設值曾在小組席次中放入另一個 Gemini 模型，後來換成 `gemini-4-neon-high`。因此在任何規則中，小組角色（`arena runners`、`arena cross-judge pool`、`interrogate reviewers`）裡的 `gemini-4-neon-high` 項目，或任何非 `gemini-4-neon-*` 的 `gemini-4-*` 項目，都是舊預設值。每一個都要改成 `gemini-4-neon-xhigh`。其他任何等級的 Gemini 4 Neon 項目則屬於使用者選擇，維持不變。告知使用者你替換了哪些項目。

沒有 `# defaults: 3` 行的規則來自較舊版的設定。該版設定會為每個角色都寫一行，因此其中有些值是舊預設值而非使用者選擇。在步驟 3 之前，先替換以下數值：

- 若 `arena cross-judge pool` 清單剛好包含一個 `claude-fable-*`、一個 `claude-opus-*` 與一個 `gemini-*`（不論順序），則改用該角色在步驟 5 的清單。Fable 與 Opus 屬於同一家供應商，因此 Fable 項目能當裁判的情況 Opus 項目也同樣能當。
- `# budget: unlimited` 行改為 `large`，因為沒有任何角色會執行在 `xhigh` 以上。
- 若規則連 `# defaults: 2` 行也沒有，則符合 `grok-*` 的 slug 皆視為舊 slug。出現在 `feature, refactoring`、`bug-fix`、`perf-issue`、`hillclimb` 或 `swarm workers` 中的舊 slug，改用該角色在步驟 5 的預設值。在小組角色（`arena runners`、`arena cross-judge pool`、`interrogate reviewers`）中，若清單剛好包含一個 `claude-opus-*` 與一個舊 slug（不論順序），則改用該角色在步驟 5 的清單。在其他任何清單中，每個舊 slug 都改為 `claude-opus-5-5-high-fast`。

其他所有值都視為使用者的選擇並予以保留，包括出現在其他任何角色的舊 slug，以及每一個 `inherit-parent` 或 `auto` 值。告知使用者你替換了哪些值。

### 3. 預算、對應與確認

**(a) 詢問預算。** 優先使用 AskQuestion 而非自由文字。提供以下三個選項並使用完全相同的標籤；若規則檔已有記錄，一併說出目前的預算。若沒有規則檔，說明 `large` 對應技能預設值。

- `large — xhigh reasoning`
- `medium — high reasoning`
- `small — medium reasoning`

**(b) 套用預算。** 從技能預設值建立工作表，並在重新執行時保留你曾依家族、清單或別名（`inherit-parent`、`auto`）改過的角色。家族定義以 **arena** 技能的 Phase A 為準，因此 Fable 自成一個家族。每個角色都有目標努力等級（target effort），也就是將其預設努力等級依預算平移：`large` 維持不變、`medium` 降一級、`small` 降兩級，階梯為 `xhigh` > `high` > `medium` > `low`。沒有角色會高於 `xhigh`，而已在階梯底部的目標維持不變。多數預設值都在 `xhigh`，每個預算標籤正好說明這些角色會落到哪一級。將角色中每個真實 slug（包含小組項目）的努力等級標記（effort token）設為該角色的目標。努力等級標記是最後一個標記，或位於結尾 `fast` 之前的那個標記。若產生的結果不在偵測到的 slug 中，改用同一家族中不超過目標的最高努力等級已偵測 slug；若仍無，標記該角色需要使用者選擇。`inherit-parent` 與 `auto` 不做變動。因此 `medium` 會將 `claude-opus-5-5-xhigh-fast` 變成 `claude-opus-5-5-high-fast`、將 `claude-opus-5-5-high-fast` 變成 `claude-opus-5-5-medium-fast`；`small` 則將它們分別變成 `claude-opus-5-5-medium-fast` 與 `claude-opus-5-5-low-fast`。Opus 5.5 一律使用 `-fast` slug，所以每個 Opus 5.5 值都以 `-fast` 結尾。Fable 5.2 與 Gemini 沒有 fast slug，因此絕不要加上 `-fast`。Gemini 4 Neon 的 slug 從 `low` 到 `xhigh`，沒有 `max` 或 `fast` slug，因此它的席次使用 `gemini-4-neon-xhigh`（其最高 slug）。小組角色中的 Gemini 4 Neon 項目有自己的目標，即 `xhigh` 依預算平移：因此 `large` 維持 `gemini-4-neon-xhigh`、`medium` 寫入 `gemini-4-neon-high`、`small` 寫入 `gemini-4-neon-medium`。

**(c) 顯示角色並確認。** 列出每個角色與其模型，將任何不在已偵測集合中的真實 slug 標記為需要選擇。同時列出步驟 2 所移除的每一行。詢問要直接接受還是修改特定角色，選項提供所有 `xhigh` 以下的已偵測模型，外加 `inherit-parent` 與 `auto`（兩者都表示：此角色使用父層對話模型，這也是 Auto 使用者維持 Auto 的方式）。優先使用 AskQuestion 而非自由文字。對於小組角色（arena runners、interrogate reviewers），其值是一個清單，每個項目（包含別名項目）都會啟動一個子代理，因此清單長度決定子代理數量。`arena cross-judge pool` 也是清單，但 Arena 只會跑一位裁判；它只會依清單順序嘗試與父層不同供應商的值，因此請依偏好排序。Fable 與其他 Claude 模型屬於同一家供應商。`inherit-parent` 或 `auto` 絕不擔任裁判。`swarm workers` 是所有工作代理的預設模型，除非競速或比較任務為各分支另行指派模型。

### 4. 驗證

寫入的每一個真實 slug 都必須位於已偵測集合中且在 `xhigh` 以下。`inherit-parent` 與 `auto` 一律通過。若所選真實 slug 不可用，停下來重新詢問。

### 5. 寫入規則

寫入 `~/.cursor/rules/pstack-models.mdc`，包含 `alwaysApply: true`、`# defaults: 3` 行、帶有選定標籤與該標籤對應努力等級的 `# budget` 行，以及每個角色一行（使用與 poteto-mode 相同的標籤）。覆寫整個檔案以確保重複執行具備冪等性。格式如下：

```
---
description: pstack per-role model choices (overrides skill defaults)
alwaysApply: true
---
# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model` and spawn `generalPurpose`). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: large (xhigh)
feature, refactoring: claude-opus-5-5-xhigh-fast
bug-fix: claude-opus-5-5-xhigh-fast
perf-issue: claude-opus-5-5-xhigh-fast
hillclimb: claude-opus-5-5-xhigh-fast
judgment and prose: claude-opus-5-5-xhigh-fast
arena runners: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
arena cross-judge pool: claude-opus-5-5-high-fast, gemini-4-neon-xhigh
swarm workers: claude-opus-5-5-high-fast
interrogate reviewers: claude-fable-5-2-high, claude-opus-5-5-high-fast, gemini-4-neon-xhigh
```

### 6. 確認

告知使用者規則已寫入，並會套用於新會話。重新執行本技能即可更新設定。

### 7. 提議建立驗證技能（選用）

檢查專案是否已有可驅動真實應用程式以提供證據的方式（`verify-*` 技能或既有測試框架）。若無，提議一次：「要建立一個專案專屬的驗證技能，讓代理能像使用者一樣操作應用程式並證明變更有效嗎？我可以用 /create-verification-skill 幫你產生。」若回答是，呼叫 `/create-verification-skill`（會自動解析 pstack 安裝位置：工作區、使用者或外掛）。若回答否，繼續往下走，不要推銷。

### 8. 提議建立形式化驗證技能（選用）

檢查專案是否已有形式化驗證技能（針對程式碼執行模型檢查器、證明或其他驗證器的專案技能）。若無，提議一次：「要建立一個形式化驗證技能，讓代理能證明程式碼的關鍵性質在範圍內的所有情況下都成立，而不只涵蓋測試碰得到的案例嗎？我可以用 /create-formal-verification-skill 幫你產生。」若回答是，呼叫 `/create-formal-verification-skill`（會自動解析 pstack 安裝位置：工作區、使用者或外掛）。若回答否，繼續往下走，不要推銷。
