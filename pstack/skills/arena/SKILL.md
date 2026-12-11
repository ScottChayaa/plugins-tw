---
name: arena
description: "同時派出 N 個平行的候選者處理同一項任務，選出一個基準版本，再把落選者最強的部分嫁接進去。用於 /arena、「arena 這個」、「丟進 arena」，或是對非簡單產出只做一次嘗試就會鎖死錯誤形狀的情況。"
disable-model-invocation: true
---

# Arena

在啟動任何作業之前，先建立一個待辦清單，每個階段（Frame、Fan out、Cross-judge、Pick、Graft、Verify）各佔一項。

## Phase A: Frame

每個候選者都會拿到相同的提示詞，因此提示詞就是契約。

1. 明確說明每個候選者要產出的成品。
2. 推導評分標準（rubric），列出 3-6 條針對*這項*任務、具體且可評分的成功條件。這是 Phase D 挑選者使用的工具；候選者只會看到任務本身。
3. 從 `~/.cursor/rules/pstack-models.mdc` 中的 `arena runners` 行挑選參賽模型，預設為 `claude-fable-5-2-high`、`claude-opus-5-5-high-fast` 與 `gemini-4-neon-xhigh`。`auto` 或 `inherit-parent` 項目代表父層模型，因此省略 `model` 並派發 `generalPurpose`。如果 Task 工具拒絕某個 slug，改用同家族中最接近的有效 slug 或捨棄該席次，至少保留兩個參賽者並說明此事。家族依前綴決定，最長匹配優先：去掉開頭的 `cursor-` 之後，依序比對 `claude-fable-*`、`claude-*` 與 `gemini-*`。其他 slug 的家族則是第一個連字號前的文字。若要探索多種設計方向就多派幾個；當工作受限於生成而非判斷敏感時，可重複使用同一個模型。依 **poteto-mode** skill 的 Subagents 章節為每個子代理選擇推理等級。
4. 依 **separate-before-serializing-shared-state** 原則 skill，為每個候選者分配獨立的輸出位置（盡可能使用 git worktree，否則使用 `/tmp/arena-<slug>/candidate-<n>/`）。

## Phase B: Fan out

在同一則訊息中以 `run_in_background: true` 一次派發全部 N 個子代理，每個都附上任務說明、共享背景資料的路徑、各自的輸出路徑，以及指示其產出成品與簡短理由說明，列出它考慮過的替代方案與捨棄的項目。

如果某個候選者沒有產出，就用剩下的 N-1 個繼續進行，並記錄該次退出。

## Phase C: Cross-judge

在 Phase B 所有候選者都完成後，從 `~/.cursor/rules/pstack-models.mdc` 中的 `arena cross-judge pool` 行派發一位唯讀評審，預設為 `claude-opus-5-5-high-fast`、`gemini-4-neon-xhigh`。評審絕不能來自父層模型的同一家廠商，且在這項檢查中 Fable 視為 Claude，因此請選用第一個來自其他廠商的項目。`auto` 或 `inherit-parent` 項目代表父層模型。如果你不知道父層模型是什麼，就使用第一個真實 slug，並註明未執行廠商檢查。如果 Task 工具拒絕某個 slug，改用同家族中最接近的有效 slug，接著嘗試下一個符合條件的項目，或是略過評審並說明此事。當你在 Phase D 閱讀成品時，評審會依路徑標籤針對每條評分標準為各候選者打分，並推薦一個基準版本。

## Phase D: Pick a base

在挑選之前，從頭到尾讀完每一個候選者的產出。逐條對照評分標準為每個候選者評分，而不是憑整體感覺，並在 Phase C 有執行評審時與跨模型評審的結果比對。對基準版本的共識可確認選擇；若意見分歧，代表其中一方有偏見或評分標準不夠明確，決定前請先讀完雙方的理由。

選出未來維護者最容易擴充、且不會破壞不變量（invariants）的基準版本。當兩個候選者感覺不相上下時，依 Laziness Protocol 偏好邊界更乾淨或 API 更小的那個。

## Phase E: Graft

再把每個落選的候選者檢視一遍，找出值得移植進基準版本的部分——通常每個候選者只取一兩處，而不是大部分內容。依 **redesign-from-first-principles** 原則 skill，親手把每一處嫁接融進去，讓結果保持在單一心智模型下的一致性，不要機械式地直接貼上。

如果候選者收斂到同一種形狀，那就是強烈共識：記錄下來並直接交付該共識形狀，不需要嫁接。如果它們分歧極大，代表 Phase A 規格定義不足：重新框定任務並重跑，而不要對分歧取平均。

## Phase F: Verify

依 **prove-it-works** 原則 skill，像對待任何其他產出一樣驗證整合後的成品。如果驗證發現了 arena 漏掉的問題，要嘛是 Phase A 設錯了（重新框定並重跑），要嘛是某個候選者有抓到但你漏了嫁接（回到 Phase E）。不要掩蓋過去。

## Outputs

一份整合後的成品，並附上一份簡短的整合筆記，說明選定的基準版本與原因、跨模型評審的結論（或 Phase C 略過評審的說明）、每一處嫁接及其來源候選者、被捨棄的項目與原因、任何收斂或退出情況，以及驗證結果。
