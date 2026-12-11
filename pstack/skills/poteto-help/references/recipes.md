# 值得複製的提示詞範本

套用時將實際路徑、技能與完成檢查替換進去即可。口語化的寫法一樣有效。

## 理解問題

- `/poteto-mode 閱讀 <thread>。用你自己的話，以淺白易懂的方式重述底層問題。`
- `/in-your-own-words <冗長或雜亂的需求>`
- `/sharpen <你正準備送出的提示詞>`
- `/reframe <你正在建置的東西，用你自己的話說明>`
- `/poteto-mode 調查為什麼會出現 <symptom>。給我目前已知的事實、你使用的資料，以及你最有可能的假設。先不要改任何程式碼。`
- `用 /how 理解 <subsystem>，接著用 /why 找出它最近為什麼壞掉。`
- `/recall 我上週在 <topic> 上的工作，然後閱讀 <issue>。`
- `/teach 我為什麼你用這種方式實作，而不是 <other way>？你做了哪些權衡？`
- `/poteto-mode 接手這個分支。閱讀決策日誌，找出已經完成的部分，然後繼續。不要重做已完成的工作。`

## 開發與修復

- Bug：`/poteto-mode <symptom>。先重現，然後修復並驗證。`
- 應用程式中的 Bug：`/poteto-mode 用 /verify-<app> 重現這個問題。如果在 main 上可以重現，就修好它並給我看影片作為證明。`
- 有低成本測試路徑的 Bug：`/poteto-mode 先重現 <bug>。如果有低成本的測試路徑，就用 /tdd 處理，然後修復並重新執行。`
- 功能開發：`/poteto-mode 新增 <behavior>。<current output> 必須保持位元組完全一致。兩者都要驗證。`
- 重構：`/poteto-mode 把 <code> 移進單一模組，零行為變更。先記錄目前輸出，並證明修改後完全不變。`
- 效能：`/poteto-mode <operation> 在 <fixture> 上耗時 <time>。追蹤它、修復量測到的成因，並給我看前後對比。`

## 設計與規劃

- `/poteto-mode 為 <feature> 製作幾個選項的原型。拍截圖或錄影片讓我比較。`
- `/poteto-mode 我們需要 <feature>。先用 /architect 設計架構，並用原型回答開放性問題。繼續前先讓我審查。`
- `/poteto-mode 先寫一篇教學，示範我會如何使用 <new package>。接著 /teach 我為什麼它比現有的更好。`
- `請 /arena 對這個討論串和我們的做法提供第二意見。`
- `/poteto-mode 把這個設計轉成計畫。拆成小型、可驗證的 PR，每一個都有自己的驗證步驟。`
- `/poteto-mode 規劃將 <library> 遷移到 <target>。拆成小型、可驗證的 PR。結果必須與原本完全一致，包括既有的 bug。`

## 審查與交付

- `/interrogate 整個分支，請保持懷疑態度。先不要改任何東西。除非是真正的 bug 或退化，否則不要挑枝微末節的毛病。` 記得也閱讀「已捨棄（Dropped）」清單。
- `/no-prose <dir or repo>` 稽核給代理人看的 Markdown，將可強制執行的規則編碼成程式碼與 lint，並透過盲測消融實驗精簡其餘內容。
- `/create-formal-verification-skill 證明 <property> 在 <module> 中成立，即使 <steps> 交錯執行或重試也一樣。` 該程式碼合併或重構後，請執行 `/maintain-formal-verification-skill`。
- `/swarm 針對 <dir> 底下的每個套件執行各自的檢查腳本。每個套件派一位 worker，彙整成一份報告。`
- `/poteto-mode 開啟 PR。小型且有順序的 commit，並在描述中附上證據。`
- `/poteto-mode 顧好這個 PR，讓它全部轉綠。` 如果只想查狀態：`/poteto-mode 檢查一下 pr <number>，還有什麼未解決的嗎？`
- `/poteto-mode 把整個 stack 合併進去。`

## 離開與回來

- `/poteto-mode 我要去睡了。從 <base> 開一個新的 worktree 完成 <goal>。完成的定義是 <checks>。保留決策日誌。commit 前不用問我。/loop 直到完成。如果幾小時後真的卡關了，就停下來寫下原因。`
- `/show-me-your-work 讓我快速掌握你昨晚做了什麼。` 先讀裡面的「需要注意（Attention）」區段。
- `/ketchup` 讓你快速掌握自上次發言以來這段對話的進展，並列出所有正在等你決定的事項。
- `/poteto-mode 對這個佇列開啟全自動模式。每個項目都是獨立的。`
- `/poteto-mode 自動處理這些變更，但不要合併，我自己來 land。`
- `/reflect 記錄我們學到的事，避免下次執行重蹈覆轍。` 只核准會改變未來決策的修改。
- `/bro` 用淺白的話重述上一則回覆。
