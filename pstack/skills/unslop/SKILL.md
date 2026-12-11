---
name: unslop
description: 清除任何文字中的 AI 腔調與破綻。
disable-model-invocation: true
---

# 去 AI 腔（Unslop）

編輯文字以移除 AI 寫作模式。掃描下方列出的模式，然後改寫。保留原意並符合預期語氣。

規則編號是其他技能引用的穩定 ID。被移除的規則會留下跳號。

3. 不要在句尾加沒有新增任何事實的「-ing」片語（「highlighting...」、「ensuring...」）。
5. 不要用模糊的歸因（「experts believe」）。點出具體來源，否則刪除。
7. 禁用 AI 詞彙：additionally、crucial、delve、enhance、foster、landscape、pivotal、showcase、testament、underscore、vibrant。
8. 直接說「is」或「has」，不要說「serves as」、「stands as」、「boasts」、「features」。
9. 不要用「not just X, but Y」。直接講重點。
10. 不要硬把想法湊成三個一組。
11. 每個事物只用一個名稱，重複使用它。
12. 除非 X 與 Y 落在真實的尺度上，否則不要用「from X to Y」。
13. 不用長破折號（em dashes）、短破折號（en dashes）或拿連字號當破折號，也不要改用括號替代。請用句號或逗號。
14. 冒號只放在清單或範例之前，絕不放在句中當連接詞。
15. 不要把每個專有名詞或縮寫都加粗。
16. 不要用重複該行內容的粗體標籤加冒號（「**Performance:** Performance improved...」）。以句號作結且補充新細節的粗體導語則沒問題。
17. 標題採用句首大寫（Sentence case）。
18. 不要使用裝飾性表情符號（emoji）。
19. 使用直引號（Straight quotes）。
20. 禁用聊天機器人套話（「I hope this helps!」、「Let me know if...」）。
22. 不要用稱讚或附和開場。直接回答。
23. 刪去填充廢話。「In order to」改成「to」。刪掉「it is important to note that」。
24. 保留詞最多只用一個：「may」。
25. 不要寫空泛的結語。陳述具體的計畫或事實。
26. 禁用抽象隱喻名詞：substrate、wedge、vector、nexus、primitive、harness、surface、scaffolding、paradigm、ratchet、north star、flywheel。改用具體詞彙。
27. 說它做什麼，不要說它感覺如何。講出機制或數字。刪掉可以一字不改貼進別的專案文件的句子。
28. 一句只講一個想法。拆開讓讀者得重讀一遍的句子。
29. 主動語態。點出行為者，除非未知或不重要。
30. 刪去副詞或改用更有力的動詞。給出數字。
31. 使用日常字眼：用「use」，不用「utilize」或「leverage」。
32. 只要有直白說法，就不要用隱喻、格言、擬人化程式碼或修辭動詞。
33. 寫出包含冠詞與動詞的完整句子。把箭頭與縮寫拼寫完整。
