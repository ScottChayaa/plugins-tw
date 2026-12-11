# 建立筆記

建立筆記功能讓使用者可以從瀏覽器或 CLI 儲存帶有標題的筆記、取消尚未完成的草稿，並從第二個使用者端檢視確認筆記已儲存。

## 子功能

- `create-open` 從每個瀏覽器進入點開啟空白編輯器。
- `create-save` 持久化儲存標題與內文。
- `create-cancel` 捨棄尚未完成的瀏覽器草稿。
- `create-cli` 從終端機建立相同結構的筆記。

## 如何進入此功能（使用者視角）

- 點選瀏覽器工具列中的 `New note` 按鈕。
- 在焦點位於可編輯欄位之外時，於瀏覽器按下 `n`。
- 在終端機執行 `notes create --title <title> --body <body>`。

## 使用 control-notes 操作

前置條件：

- Notes 於 `http://127.0.0.1:4173` 正常運作。
- 沒有標題為 `Release checklist` 的筆記。
- `control-notes doctor` 回報預期的 URL 與可拋棄的資料目錄。

- **開啟編輯器。** 選擇 `New note`。執行 `control-notes browser click --role button --name "New note"`。畫面上出現名為 `Note editor` 的表單，且焦點位於 `Title` 文字方塊中。
- **輸入內容。** 輸入標題與內文。執行 `control-notes browser fill --role textbox --name "Title" --value "Release checklist"` 與 `control-notes browser fill --role textbox --name "Body" --value "Tag and publish"`。`Save note` 按鈕變為可用狀態。
- **儲存筆記。** 選擇 `Save note`。執行 `control-notes browser click --role button --name "Save note"`。畫面上出現名為 `Note saved` 的狀態訊息，且標題顯示為 `Release checklist`。
- **確認持久化儲存。** 返回筆記列表並重新開啟該筆記。執行 `control-notes browser click --role link --name "All notes"` 與 `control-notes browser click --role link --name "Release checklist"`。編輯器顯示兩項已儲存的內容。
- **取消草稿。** 開啟一則新筆記，輸入 `Discard me`，然後選擇 `Cancel`。執行 `control-notes browser click --role button --name "New note"`、`control-notes browser fill --role textbox --name "Title" --value "Discard me"` 與 `control-notes browser click --role button --name "Cancel"`。畫面返回筆記列表，且不存在 `Discard me` 連結。
- **CLI 進入點。** 建立第二則筆記。執行 `control-notes cli -- notes create --title "CLI note" --body "Created from terminal" --format json`。結束代碼為 `0`，且 stdout 包含新筆記的 ID 與標題。
- **證明。** 從 `All notes` 重新開啟兩則已儲存的筆記。執行 `control-notes browser snapshot --aria --path artifacts/create-note/list.aria.txt` 與 `control-notes browser screenshot --path artifacts/create-note/list.png`。產物中顯示 `Release checklist` 與 `CLI note`。

## 注意事項

- 在文字方塊擁有焦點時按下 `n` 會輸入該字元，而不是開啟新編輯器。
- 標題在儲存時會去除前後空白。請斷言渲染後的標題，而非草稿輸入欄位的值。
- 僅有儲存狀態訊息不足作為證明。務必從列表中重新開啟該筆記。
- 在測試資料清理期間移除 `Release checklist` 與 `CLI note`，但保留它們的證明產物。
