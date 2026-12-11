---
name: principle-migrate-callers-then-delete-legacy-apis
description: "當引入新的內部 API 而舊呼叫端仍存在時套用。在同一波改動中遷移呼叫端並刪除舊 API，而不是保留相容層。"
disable-model-invocation: true
---

# 遷移呼叫端後刪除舊 API

- 更新測試以斷言新的契約，並刪除只用來保護重構前實作細節的測試

**適用時機：**
- 沒有外部使用者依賴向後相容性
- 專案可以承接協調一致的破壞性變更
- 新 API 是簡化或重構計畫的一部分
