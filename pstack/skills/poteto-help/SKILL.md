---
name: poteto-help
description: 引導使用者完成 pstack 設定、使用 /poteto-mode，以及為任務挑選技能、劇本或原則。輸入 /poteto-help 加上問題即可使用。
disable-model-invocation: true
---

# Poteto 說明（Poteto help）

回答使用者關於 pstack 的問題、提供一段他們可直接送出的提示詞，並附上答案來源檔案的連結。面對說明性質的問題時，不要直接開始執行工作。使用者問的是「怎麼做」，而一次 pstack 執行會消耗真實的 token，因此應由他們自行送出提示詞。

要求執行工作的訊息（例如「用 pstack 修這個 bug」）不是說明問題。請閱讀 [`poteto-mode`](../poteto-mode/SKILL.md)，在該模式下完成工作，並提一次使用 Custom Mode 可以讓它持續啟用。

這份檔案將問題對應到存放答案的技能與指南頁面。這些檔案擁有詳細內容。在引用前先閱讀你導向的檔案，當它與這份對照表不一致時，以該檔案為準。這裡的連結指向已安裝外掛內部的檔案，使用者可能無法開啟，因此請提供該檔案的公開副本：`https://github.com/cursor/plugins/blob/main/pstack/` 加上其路徑。

## 了解他們的需求

從訊息與對話中推斷需求。若有明確情境（例如「哪個技能用來審查 PR？」），直接進入對應區段。若需求仍不明確，提出一個包含以下選項的單選題，然後只回答他們選擇的區段：

- 完成初始設定
- 使用 `/poteto-mode` 開始任務
- 為情境挑選技能
- 修正出錯的執行
- 打造屬於自己的 pstack

檢查會影響答案的狀態，且只在有影響時才提及：

- 沒有 `~/.cursor/rules/pstack-models.mdc` 代表該使用者尚未執行過 `/setup-pstack`，因此每個角色都使用其預設模型。
- 專案中沒有 `verify-*` 技能或其他應用程式測試框架（app harness），代表代理沒有腳本化的方式來驅動應用程式。當問題與證明變更有效相關時，提及 `/create-verification-skill`。
- 專案中沒有形式化驗證（formal verification）技能，代表沒有超出測試觸及範圍的性質檢查。當問題涉及競爭條件（race）、不變量（invariant）或其他測試罕見觸及的案例時，提及 `/create-formal-verification-skill`。若已存在該技能，且其涵蓋的程式碼在它記錄的上次同步 commit 之後有變動，當問題觸及該程式碼時提及 `/maintain-formal-verification-skill`。

當模型規則缺失且這點重要時，詢問使用者現在是否要為每個角色挑選模型並設定推理預算。這在使用者是新手、問題與設定或成本有關，或答案取決於實際執行哪些模型時特別重要。每次對話最多詢問一次。若需求也還不明確，將兩個問題合併在一起問。提供兩個選項：

- 現在設定：給他們 `/setup-pstack` 來輸入，並同時回答他們的問題。
- 稍後再說：回答他們的問題，並加上一行說明在執行 `/setup-pstack` 之前，每個角色都會維持其預設模型。

## 完成初始設定

1. 在對話中使用 `/add-plugin pstack` 安裝，或從側邊欄的 Customize 安裝。
2. 執行 [`/setup-pstack`](../setup-pstack/SKILL.md)。它會詢問推理預算、為每個角色對應模型並寫入規則。該規則適用於新對話。接著它會各提議一次為專案產生驗證技能與形式化驗證技能，除非專案裡已經有了。
3. 使用 `/poteto-mode`、一個目標，以及一項可判定通過或失敗的檢查，開始一項真實任務。

安裝本身不會改變任何事，直到使用者呼叫某個技能。只有 `/setup-pstack` 會依照使用者的話自動載入。詳情請見 [README](../../README.md) 與 [指南第 1 頁](../../docs/guide/01-setup.md)。可依照 [`references/prompting.md`](references/prompting.md) 提議陪他們一起撰寫第一個提示詞。

如果使用者擔心成本，說明 token 花在哪裡以及如何減少消耗。pstack 會把額外的 token 花在子代理與審查小組（review panels）上。重新執行 `/setup-pstack` 並選擇較小的預算或較便宜的模型。將角色設為 `auto` 或 `inherit-parent` 會讓它使用對話本身的模型，當對話執行在 Auto 或較便宜的模型上時能省下 token。較短的小組清單會啟動較少的子代理（每個項目一個）。把 `/poteto-mode` 留給需要嚴謹度的工作。

pstack 是為 Cursor 打造的，也可以在 Claude Code 中透過 `/plugin marketplace add cursor/plugins`，接著 `/plugin install pstack@cursor-plugins` 安裝。在 Claude Code 中，每個指令都帶有 `pstack:` 前綴，例如 `/pstack:poteto-mode`。[Claude Code 轉接器](../../docs/harness/claude-code.md) 會對應 Cursor 的名稱，而需要 Cursor 專屬功能（例如 Bugbot 或 Automations）的步驟會跳過並附上一行說明。

其他工具也能讀取這些技能，因為它們採用 Agent Skills 格式。但多數工作流程技能（包含 `/poteto-mode`、`/how` 與 `/teach`）會啟動 Cursor 子代理（部分具有依角色指定的模型），且 Custom Modes 與 `/loop` 是 Cursor 功能，因此這些部分在其他工具上可能無法運作。

## 使用 `/poteto-mode` 開始任務

`/poteto-mode` 會將任務對應到一份劇本（playbook），把劇本的步驟複製到待辦清單，並在步驟需要時執行其他技能。好的提示詞會說明目標與如何判定完成。它不會列出技能清單，因為手寫的順序往往會漏掉或打亂劇本原本會保留的步驟。在幫忙撰寫提示詞前先閱讀 [`references/prompting.md`](references/prompting.md)。[指南第 2 頁](../../docs/guide/02-poteto-mode.md) 有範例。

`/poteto-mode` 是否會持續啟用，取決於使用者的啟動方式：

- 在 `/poteto-mode` 上按 Enter 只會把該技能附加在單一訊息上。隨著對話推進，它的效果會淡出。
- 在 Mac 上按 Option+Enter 或在 Windows 上按 Alt+Enter，或從技能項目選擇 Use as Mode，會將它設為 Custom Mode。它會在每一輪對話中保持在上下文裡，直到使用者離開該模式，而且不會干擾閒聊回合。
- Cursor 的文件列出 Custom Modes 適用於 Agents Window 與 CLI。在其他介面，請在每個新任務開始時輸入 `/poteto-mode`。

談到這點時附上 [Cursor 技能文件](https://cursor.com/docs/skills)。對話中途說「new task」會讓模式重新配對一份新的劇本。`/poteto-mode` 已經為其劇本步驟啟動的子代理使用 `poteto-agent`。若想讓自己啟動的子代理也具備相同風格，請使用 `subagent_type: "poteto-agent"` 來啟動。

## 挑選技能

預設答案是 `/poteto-mode`，它會在步驟需要時自動執行大多數其他技能。當使用者想要比劇本給的更多或更少時，直接點名特定技能。推薦前先閱讀該技能，並提供一個範例提示詞。

| 使用者想要 | 技能 |
|---|---|
| 嚴謹地執行任何非瑣碎的任務 | [`/poteto-mode`](../poteto-mode/SKILL.md) |
| 在代理開始前確認它已理解目標與問題 | [`/in-your-own-words`](../in-your-own-words/SKILL.md) |
| 在送出前把提示詞改寫得更深入而非更冗長：頂尖專業人士會補上什麼、他們的原始素材與方法，以及外部檢查。它只回傳提示詞而不執行任務 | [`/sharpen`](../sharpen/SKILL.md) |
| 學習所建構事物的專家術語（含借自鄰近領域的詞彙，且每個引用來源都經過查核），並用這些術語改寫原本的描述 | [`/reframe`](../reframe/SKILL.md) |
| 了解程式碼目前如何運作，或新程式碼應該放在哪裡 | [`/how`](../how/SKILL.md) |
| 了解程式碼為何設計成這樣，或某個數字從何而來 | [`/why`](../why/SKILL.md) |
| 用白話理解某項變更或子系統 | [`/teach`](../teach/SKILL.md) |
| 補上自己最近在某個主題上的工作進度 | [`/recall`](../recall/SKILL.md) |
| 用白話與小型視覺圖快速掌握這段對話自上次訊息以來的所有變化，並列出所有等待自己決定的事項且單靠回覆就能做決定 | [`/ketchup`](../ketchup/SKILL.md) |
| 像 `/ketchup` 一樣補進度，但以短篇帶字幕的投影片影片呈現，並在下方以文字附上待決事項 | [`/ketchup-video`](../ketchup-video/SKILL.md) |
| 了解一個小型 diff 可能在範圍之外破壞什麼 | [`/blast-radius`](../blast-radius/SKILL.md) |
| 在撰寫跨越函式邊界的程式碼前先敲定型別與模組形狀 | [`/architect`](../architect/SKILL.md) |
| 針對同一份簡報取得多次嘗試並合併出最佳版本 | [`/arena`](../arena/SKILL.md) |
| 以雲端代理平行對切片執行檢查，或讓多個工作代理競速 | [`/swarm`](../swarm/SKILL.md) |
| 讓不同模型審查一份 diff 並試圖找出破綻 | [`/interrogate`](../interrogate/SKILL.md) |
| 在有低成本本地測試時以測試先行（test-first）方式修 bug | [`/tdd`](../tdd/SKILL.md) |
| 在 `.ts` 或 `.tsx` 工作套用 TypeScript 規則 | [`/typescript-best-practices`](../typescript-best-practices/SKILL.md) |
| 在審查前使用非原作者的審查者清除多餘註解 | [`/no-comments`](../no-comments/SKILL.md) |
| 清除散文中的 AI 腔調與破綻 | [`/unslop`](../unslop/SKILL.md) |
| 依標準撰寫文件、RFC、README、PR 描述或 commit 訊息 | [`/technical-writing`](../technical-writing/SKILL.md) |
| 用白話重聽一次上一則回覆 | [`/bro`](../bro/SKILL.md) |
| 提供代理腳本化的方式來驅動應用程式並證明行為 | [`/create-verification-skill`](../create-verification-skill/SKILL.md) |
| 讓驗證技能與其功能對照表重新與應用程式對齊 | [`/maintain-verification-skill`](../maintain-verification-skill/SKILL.md) |
| 形式化驗證競爭條件、不變量或其他測試罕見觸及的性質 | [`/create-formal-verification-skill`](../create-formal-verification-skill/SKILL.md) |
| 在涵蓋的程式碼變更後重新對齊形式化驗證，並分辨失敗是模型漂移還是真實 bug | [`/maintain-formal-verification-skill`](../maintain-formal-verification-skill/SKILL.md) |
| 將 TLA+ 模型或 Lean 4 證明以 Mermaid 圖表呈現，附帶到達每個規則違規或未證明缺口的最短路徑 | [`/statechart`](../statechart/SKILL.md) |
| 在回報或採取行動前審查效能數據 | [`/benchmark-checklist`](../benchmark-checklist/SKILL.md) |
| 執行大型或跨領域的變更，或要在離開一段時間後回來審查的任務 | [`/figure-it-out`](../figure-it-out/SKILL.md) |
| 在執行期間保留決策日誌，並在事後檢視 | [`/show-me-your-work`](../show-me-your-work/SKILL.md) |
| 為每個角色挑選模型與推理預算 | [`/setup-pstack`](../setup-pstack/SKILL.md) |
| 將自己的工作習慣轉換成個人模式技能 | [`/automate-me`](../automate-me/SKILL.md) |
| 將已完成任務學到的經驗轉換成技能修改 | [`/reflect`](../reflect/SKILL.md) |
| 防止代理在這個儲存庫重複犯相同的錯 | [`/correct`](../correct/SKILL.md) |
| 稽核面向代理的散文、以程式碼和檢查取代可強制執行的規則，並以盲測消融修剪其餘文字 | [`/no-prose`](../no-prose/SKILL.md) |
| 建立一個能透過 webhook 喚醒 Grok Bot 的按鈕頁面 | [`/make-bot-ui`](../make-bot-ui/SKILL.md) |
| 認識並導覽 pstack | `/poteto-help` |

若此技能目錄旁有未列在表中的技能目錄，請讀取其 frontmatter 並依照其 description 導向。`principle-*` 目錄涵蓋於下方的原則區段。

容易混淆的選項：

- `/how` 解釋程式碼做什麼。`/why` 解釋背後的理由。`/teach` 會執行其中一個或兩者，並用白話解釋結果。
- `/arena` 給每個工作代理同一份簡報並合併最佳部分。`/swarm` 將工作切分成切片或進行競速並回傳一份報告。
- `/interrogate` 審查 diff 本身。`/blast-radius` 尋找 diff 之外的破壞點，並證明讓該變更安全成立的那個關鍵事實。
- `/recall` 跨近期對話重建上下文。`/ketchup` 只涵蓋本段對話自使用者上次訊息以來的內容。接續某個特定對話或分支屬於 Session pickup 劇本。
- `/figure-it-out` 設計一次嚴謹的執行。Autonomous run 劇本則驅動單一任務直到達成完成條件。
- `/correct` 從反覆出現的代理錯誤出發並將修正編碼化。`/no-prose` 則是自上而下稽核現有文件、規則與技能，並刪除未通過盲測消融的散文。

不在 pstack 中的功能：

- `/deslop`、`control-cli` 與 `control-ui` 隨附於 `cursor-team-kit` 外掛。
- `/loop` 與 `/create-skill` 是 Cursor 內建功能。
- pstack 沒有 `/orchestrate` 技能。如果斜線選單出現 `/orchestrate`，那是由其他外掛提供的。

## 劇本與原則

劇本（Playbooks）是 `/poteto-mode` 內部的步驟清單，不是獨立技能，因此沒有斜線指令。在 `/poteto-mode` 裡描述任務就會自動挑選對應劇本，而以下用語可以直接指定劇本：

- 「babysit this pr」或「check on pr 123」會執行 Babysit。它會將 PR 推進到可合併狀態並停在那裡。除非使用者要求 merge、land 或 ship，否則不會合併。
- 「land the stack」會執行 Shipping。
- 「take over this branch」會執行 Session pickup。
- 「pause safely」會執行 Pause safely。
- 「full autopilot on this queue」會執行 Autopilot-full。「autopilot, don't merge」會執行 Autopilot-stack。
- 「run the eval playbook」會執行 Eval。

若未啟用 `/poteto-mode`，像是「babysit this pr」這類用語可能會改啟動 Cursor 內建的同名技能。[`poteto-mode`](../poteto-mode/SKILL.md) 的 Playbooks 區段列出了所有劇本。[指南第 6 頁](../../docs/guide/06-verify-and-ship.md) 涵蓋開啟、看顧與合併 PR。

pstack 沒有規劃專用技能。Cursor 的 Plan Mode 可以與它搭配使用。對於跨階段或堆疊 PR 的工作，在 `/poteto-mode` 中要求規劃會執行 [Multi-phase plan 劇本](../poteto-mode/playbooks/multi-phase-plan.md)，它只撰寫計畫而不實作。遇到設計問題時，Prototype 劇本或 `/architect` 會先在程式碼中敲定方向。

原則（Principles）是單一規則的技能，`/poteto-mode` 會閱讀並在回覆中引用它們。使用者很少直接呼叫原則，而是用原則名稱來引導，例如「套用 prove it works，給我看真實輸出」。輸入 `/principle-<name>` 仍可隨需載入單一原則。[指南第 8 頁](../../docs/guide/08-principles.md) 列出了所有原則。

## 修正出錯的執行

| 症狀 | 修正方式 |
|---|---|
| 幾輪之後模式不再套用 | 它是用 Enter 啟動的。改用 Custom Mode 啟動，或在每個任務開始時都加上 `/poteto-mode`。 |
| 一個單純的問題被當成上個任務的下一步 | 說「new task」，或明說這輪不需要該模式。 |
| 新的模型選擇沒有生效 | `/setup-pstack` 寫入的規則只套用於新對話。開一個新對話。 |
| 執行成本比預期高 | 見「完成初始設定」中的成本段落。 |
| 某個技能沒有自動載入 | 只有 `/setup-pstack` 會依照使用者的話自動載入。其餘技能要靠使用者手動輸入，或由 `/poteto-mode` 在需要時執行，且它不會執行所有技能。 |
| 平行代理互相覆寫檔案 | 給每個代理各自的 worktree，或改以雲端代理執行（每個都有獨立機器）。 |
| 隔夜執行一直在動卻沒完成任何事 | `/loop` 需要可判定通過或失敗的檢查，而不是時間長度。見 [指南第 7 頁](../../docs/guide/07-overnight.md)。 |
| 回覆光憑建置通過就宣稱成功 | 要求提供真實的指令、流程、儲存值或效能分析。這就是 prove-it-works 原則。 |

針對跑偏的執行，[`references/prompting.md`](references/prompting.md) 提供了一句話糾偏指南。[指南第 10 頁](../../docs/guide/10-recipes-and-pitfalls.md) 有更多常見陷阱與值得複製的實戰配方。

## 打造屬於自己的 pstack

- [`/automate-me`](../automate-me/SKILL.md) 會從使用者自己的歷史紀錄草擬個人模式技能，可與 `/poteto-mode` 並用。
- 任務結束後的 [`/reflect`](../reflect/SKILL.md) 會將該次會話的經驗轉換成待使用者核准的技能修改。
- `/poteto-mode write a skill for <workflow>` 會執行撰寫技能劇本（authoring playbook）。Eval 劇本則以盲測驗證技能修改。
- 在獨立的 PR 中修復表現異常的技能，不要混在出錯的功能開發 PR 裡一起改。

[指南第 9 頁](../../docs/guide/09-make-it-yours.md) 涵蓋上述每一項。

## 回覆格式

先給出答案。最多在程式碼區塊中提供一個範例提示詞（適合時改寫自 [`references/recipes.md`](references/recipes.md)），然後附上該檔案連結。除非使用者要求完整導覽圖，否則保持簡短。
