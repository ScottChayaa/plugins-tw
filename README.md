# plugins-tw

`/home/scott/github/plugins` 的繁體中文逐字翻譯鏡像倉庫，目前收錄 `pstack` 套件。

## 目錄結構

- `pstack/skills/<skill>/SKILL.md`：對應原版 `/home/scott/github/plugins/pstack/skills/<skill>/SKILL.md` 的逐字繁體中文版
- `TRANSLATION_LOG.md`：原版基準 Commit、已翻譯清單（含原版 blob hash）、待翻譯項目與歷次修訂紀錄
- `scripts/check-sync.sh`：比對原版倉庫是否有新增、修改或刪除檔案的檢查腳本

## 檢查原版是否有更新

原版 `/home/scott/github/plugins` 執行 `git pull` 後，執行：

```bash
./scripts/check-sync.sh
```

若要直接看某個檔案或整體的具體 diff：

```bash
./scripts/check-sync.sh --diff
```
