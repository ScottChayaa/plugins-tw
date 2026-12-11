# 搜尋筆記

搜尋功能讓使用者可以依標題或內文文字尋找筆記、檢視符合的筆記，並區分無符合結果與搜尋功能無法使用的情況。

## 子功能

- `search-open` 從每個支援的瀏覽器進入點開啟搜尋。
- `search-match` 在不修改筆記資料的情況下回傳標題與內文的符合結果。
- `search-open-result` 在筆記編輯器中開啟搜尋結果。
- `search-empty` 對無符合結果的查詢顯示完整的空白狀態。
- `search-clear` 清除查詢並還原最近筆記檢視。
- `search-cli` 從終端機回傳相同的符合筆記。

## 如何進入此功能（使用者視角）

- 點選瀏覽器工具列中的 `Search` 按鈕。
- 在焦點位於可編輯欄位之外時，於瀏覽器按下 `/`。
- 在終端機執行 `notes search <query>`。

## 使用 control-notes 操作

前置條件：

- Notes 於 `http://127.0.0.1:4173` 正常運作。
- 可拋棄的資料目錄中包含 `Quarterly plan`，其內文包含 `Draft budget`。
- `control-notes doctor` 回報預期的 URL 與資料目錄。

- **工具列進入點。** 選擇 `Search` 按鈕。執行 `control-notes browser click --role button --name "Search"`。畫面上出現名為 `Search notes` 的對話框，且焦點位於其搜尋方塊中。
- **鍵盤進入點。** 關閉對話框、將焦點移回頁面，並按下 `/`。執行 `control-notes browser press --key "/"`。畫面上出現相同的對話框，且頁面不會插入斜線。
- **標題符合。** 輸入 `quarterly`。執行 `control-notes browser fill --role searchbox --name "Search notes" --value "quarterly"`。`Search results` 列表包含 `Quarterly plan` 且不包含 `Grocery list`。
- **內文符合。** 將查詢替換為 `budget`。執行 `control-notes browser fill --role searchbox --name "Search notes" --value "budget"`。結果 `Quarterly plan` 保持可見，並附帶內文符合片段摘要。
- **開啟結果。** 選擇 `Quarterly plan`。執行 `control-notes browser click --role link --name "Quarterly plan"`。對話框關閉，且編輯器標題顯示為 `Quarterly plan`。
- **空白狀態。** 重新開啟搜尋並輸入 `volcano`。執行 `control-notes browser fill --role searchbox --name "Search notes" --value "volcano"`。搜尋完成後，畫面上出現名為 `No matching notes` 的狀態訊息。
- **清除查詢。** 選擇 `Clear search`。執行 `control-notes browser click --role button --name "Clear search"`。搜尋方塊變為空白，且 `Recent notes` 區域取代結果列表。
- **CLI 符合。** 從終端機執行搜尋。執行 `control-notes cli -- notes search "quarterly" --format json`。結束代碼為 `0`，且 stdout 包含一個標題為 `Quarterly plan` 的物件。
- **CLI 無符合。** 搜尋不存在的值。執行 `control-notes cli -- notes search "volcano" --format json`。結束代碼為 `0`，且 stdout 為 `[]`。
- **證明。** 擷取已有結果的狀態。執行 `control-notes browser snapshot --aria --path artifacts/search/results.aria.txt` 與 `control-notes browser screenshot --path artifacts/search/results.png`。兩份產物皆可辨識 Notes、查詢字詞與 `Quarterly plan`。

## 注意事項

- 在編輯器或搜尋方塊擁有焦點時按下 `/` 會輸入文字，而不是開啟搜尋。
- 結果會在短暫的防抖（debounce）後更新。請等待結果列表或空白狀態出現，而非使用固定時間的等待（sleep）。
- 除非使用者啟用 `Include archived`，否則已封存的筆記會被排除。
- CLI 預設輸出為人類可讀格式。請使用 `--format json` 以進行穩定的斷言。
- 開啟搜尋結果會改變瀏覽器狀態。在證明另一筆查詢之前，請先重新開啟搜尋。
