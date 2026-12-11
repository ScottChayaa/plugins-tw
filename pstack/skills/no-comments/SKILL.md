---
name: no-comments
description: "啟動 Comment Sicko、修復接受的發現，並為聲稱的限制條件提供編碼方案。"
disable-model-invocation: true
---

# 無註解（No comments）

啟動 Comment Sicko。針對接受的發現採取行動。

尊重 Comment Sicko 的全新視角。

## 範圍

使用呼叫者指定的檔案或 diff。否則使用相對於基準分支（預設為 `main`）的目前 diff，包含工作樹（working tree）。

## 步驟

1. 啟動 `Task`，並設定 `subagent_type: "comment-sicko"`。傳入範圍。依照 **poteto-mode** 技能的 Subagents 區段，為該工作挑選每個子代理的推理等級。不要重述它的規則。
2. 檢視其報告與 diff。駁回對應用程式碼的編輯、超出範圍的改動、受例外保護的刪除、誤述的 `MUST KILL` 理由，以及將保留的刻意程式碼視為有罪的標記。針對我們自家程式碼中令人意外之處的重塑標記仍維持可執行狀態。不要還原那些註解。保留（keep）只有在具備證明其關乎我們無法變更之事物的證據時才能成立。稽核遺漏的範圍內 lint 與 TypeScript 抑制註解。正確性或安全性相關的抑制註解仍維持可執行的 `MUST KILL`。只有在具備確切例外與範圍內證據時才還原刪除項目。在接受薄弱的 `IMPORTANT` 或 `do not remove` 刪除或保留之前，追蹤其符號或對其執行 `/why`。若刪除項目含糊不清，不要還原。若保留項目被反駁或仍然含糊不清，將其刪除。針對一份被駁回的報告進行還原並附帶指明失敗原因重新執行。若第二次仍被駁回，回報其為未解決，並使 `/no-comments` 失敗。
3. 透過刪除死路徑、移除參數或使用真實 API，直接修復瑣碎的已接受標記。若任何修復需要設計架構形狀，針對已接受的項目集合與周圍程式碼執行一次 `/architect`。停在草圖階段。Architect 負責塑形。步驟 4 負責實作。
4. 在範圍內實作最小的根本原因修復。移除每個被點名的變通方案（workaround）。若根本原因超出範圍，落地最小的範圍內修復並將其餘部分回報為未解決。**principle-fix-root-causes** 與 **principle-redesign-from-first-principles** 技能僅指引意圖。兩者皆未授權擴大邊界或修復範圍外的實例。絕不要硬塞症狀防護（symptom guards）。
5. 限制條件註解（Constraint comments）會寫 `do not remove`、`do not change wording` 或 `talk to X before changing`。保留關於我們無法變更之事物的保留項。提供範圍內成本最低的型別、執行期、測試或 CI lint。等待互動式核准。無人值守（Unattended）與評測（eval）模式需要呼叫者事先核准。若獲核准，先編碼再刪除。否則刪除它、將該限制條件回報為未解決，並草擬超出範圍的工作。
6. 回報刪除數量、還原的註解、重新執行次數、architect 草圖、修復內容、編碼提案、已完成的編碼、未強制執行的限制條件，以及其他未解決的工作。
