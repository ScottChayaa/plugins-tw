### Worktree 與模擬器清理（Worktree and simulator cleanup）

1. 快照與稽核。先記錄 `df -h /`，接著執行 `scripts/worktree-audit.sh [-b <pr-base-ref>] [repo-path]`（`principle-build-the-lever`）。若未帶 `-b`，它會針對 `origin/HEAD` 檢查 `MERGED`，因此當 PR 以其他分支為目標時請傳入 `-b origin/<branch>`。它會從 `git worktree list` 讀取路徑，絕不手打，因為手打的 `myrepo-worktrees/x` 會漏掉位於 `.cursor/worktrees/myrepo/x` 的那一個（`principle-encode-lessons-in-structure`）。它會依大小、存在時間、合併狀態、未提交工作、PR 狀態，以及最近碰過它的對話，為每個 worktree 分類並建議歸屬分類（bucket）。對話紀錄掃描較慢，請放背景執行。
2. 分類建議只是參考，不是刪除許可。釘選與進行中的對話才是真正的產物（`principle-prove-it-works`）。從使用者或側邊欄取得該清單，並交叉比對每一個候選項目。稽核工具曾經將使用者釘選中的 worktree 標記為 `safe`，因此釘選清單永遠優先。
3. 刪除前先驗證使用狀態。針對每一筆 `verify-recent-chat` 或任何你有疑慮的項目，扇出子代理去閱讀對話紀錄，回報該對話是否已釘選或仍在進行中，以及它碰到了哪些 worktree（`principle-guard-the-context-window`，對話紀錄篇幅龐大）。釘選的對話會透過背景子代理在相鄰 worktree 中產生 arena 與重現用的樹，即使它們的名字從未出現在側邊欄裡，也仍處於使用中。依「子代理（Subagents）」章節的指引，為每個子代理挑選適合該工作的推理等級。
4. 遇到不可逆資料遺失時暫停。`wip:N` 代表 N 筆已追蹤但未提交的編輯。先展示 diff 並取得決定，因為移除乾淨的 worktree 可從分支復原，但未提交的工作刪掉就沒了。`scratch:N` 是未追蹤的暫存檔，可安全丟棄，但請列出檔名。依「自主權（Autonomy）」原則，乾淨、已合併且未使用中的可以直接處理；`wip` 與使用中的則必須暫停。
5. 修剪已確認的清單。逐一路徑執行 `git worktree remove --force <path>`。若目錄因被忽略的建置產物而殘留，將其 `rm -rf`，接著執行 `git worktree prune`。分支 ref 仍會保留，因此不會遺失任何 commit。最後用 `df -h /` 與重新列出 worktree 加以確認。
6. 模擬器與其他空間回收項目。模擬器通常是下一個最大的空間來源：執行 `xcrun simctl --set testing delete all`（XCTestDevices 複製體）、`xcrun simctl delete unavailable`，以及先執行 `xcrun simctl runtime list` 再以 `runtime delete <id>` 刪除舊版 runtime。若有需要可進一步清理：Xcode `DerivedData` 與 `iOS DeviceSupport`、`~/Library/Application Support/Cursor`（`state.vscdb.backup`，以及 `snapshots/roots/<root>`，其中以曾作為工作區開啟的資料夾命名的 `<root>` 會不斷膨脹）、套件快取（pnpm、uv、brew、yarn）。只清理使用者未指定保留的快取。

這是唯一一份會刪除使用者狀態、且沒有程式碼審查能攔住失誤的劇本，因此上述各項關卡本身就是審查。

**回覆內容：**清理前後的 `df -h /` 與回收空間、已修剪的 worktree 清單，以及每個被保留下來項目的單行原因（被哪個對話使用中，或有未提交的工作）。
