---
name: principle-laziness-protocol
description: "在重構、評估 diff 大小，或想新增抽象層、分層或訊號傳遞時套用。傾向刪除與能解決問題的最小改動。"
disable-model-invocation: true
---

# 懶惰協議

- **集中決策。**不要在多個地方重複做同一個選擇。把它放在單一事實來源背後，並把結果當成簡單的旗標傳遞。
- **最小化 diff。**做能解決問題的最小改動。更少的行數勝過「優雅」的樣板程式碼。
