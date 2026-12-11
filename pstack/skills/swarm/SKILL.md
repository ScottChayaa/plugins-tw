---
name: swarm
description: "扇出 N 個平行工作代理、等待全部完成並回傳一份彙整報告。用於 /swarm、「swarm this」，或平行覆蓋檢查、競速、嚴苛關卡與探索。"
disable-model-invocation: true
---

# 蜂群（Swarm）

## 開始

在啟動任何項目之前，先建立一份待辦清單，每個階段一筆。

1. Frame
2. Fan out
3. Aggregate
4. Report

## 階段 A：定框（Frame）

1. 說明完成條件，以及蜂群必須回傳的產物或報告。
2. 選擇形狀：切分成多個切片、讓 N 個工作代理在相同簡報上競速，或兩者混合。對於競速或混合形狀，在啟動前先宣告採用 `first pass`、`rank all` 或 `best-of`。
3. 從 `~/.cursor/rules/pstack-models.mdc` 的 `swarm workers` 行挑選工作代理模型。若該規則檔或該行不存在，使用 `claude-opus-5-5-high-fast`。若為 `auto` 或 `inherit-parent`，省略 `model` 讓工作代理沿用父層模型。若 Task 工具拒絕某個 slug，改用預設值並明說。若連預設值也被拒絕，改用其錯誤訊息中同家族最接近的有效 slug。若是模型競速，事前明講每個分支的模型。依照 **poteto-mode** 技能的 Subagents 區段，為該工作挑選每個子代理的推理等級。
4. 當工作代理會寫入檔案時，給每個工作代理各自獨立的可寫輸出。當工作代理負責驗證或量測 commit 時，每份簡報必須指明精確的 SHA。量測簡報也要寫明方法（樣本數、單一樣本定義、順序）。工作代理必須在結果中同時記錄這兩項。

## 階段 B：扇出（Fan out）

在單一訊息中啟動全部 N 個工作代理，參數設為 `subagent_type: generalPurpose`、`environment: "cloud"`、`run_in_background: true`，以及步驟 3 的模型（`auto` 或 `inherit-parent` 時留空）。只有當工作代理需要存取使用者本機電腦上的內容時，才使用 `environment: "local"`。

當工作代理必須從非預設的已推送分支出發時，傳入 `cloud_base_branch`。

每份簡報都必須能獨立運作。包含目標、範圍、確切切片或競速分支、驗證方式與回報內容。報告使用 `PASS`、`ISSUES` 或 `BLOCKED` 並附上證據。能夠證明缺陷的工作代理必須回報 `ISSUES`，並列出它能證明的所有問題，而不只第一個。

如果有工作代理中途掉線，以 N-1 繼續推進並在報告中註明。

## 階段 C：彙整（Aggregate）

讀取最終結果。若某份結果沒有記錄簡報所指定的 SHA 與方法，將其丟棄並重啟該工作代理一次。若第二次依然缺漏，記錄為一個缺口（gap）。缺口不算通過。對於覆蓋檢查，每個必要切片都必須有結果。對於競速，套用事前宣告的挑選規則（first pass、rank all 或 best-of）。不要直接貼上工作代理的原始輸出傾印。

## 階段 D：報告（Report）

在對話中回傳一份整合報告，包含結果表格、一行式問題摘要、缺口或掉線紀錄，以及（若有使用）競速規則。
