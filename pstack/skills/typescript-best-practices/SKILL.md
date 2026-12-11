---
name: typescript-best-practices
description: TypeScript 最佳實踐。在閱讀或編輯任何 .ts 或 .tsx 檔案時使用。
paths: ["**/*.ts", "**/*.tsx"]
disable-model-invocation: true
---

# TypeScript 最佳實踐（TypeScript best practices）

先套用 **type-system-discipline** 原則技能。

| 規則 | 摘要 |
|------|---------|
| 辨別聯集（Discriminated unions） | 使用 `kind` 字面值辨別欄位來建模變體，讓不可能的狀態無法被表示。不要用一堆選用欄位的袋子物件。 |
| 品牌型別（Branded types） | 用 `& { readonly __brand: "X" }` 為原始型別加上品牌，避免互相混用。在邊界驗證一次即可。品牌必須來自實際驗證的型別守衛（`input is AgentId`），絕不來自 `as`。 |
| 建構式建模（Constructive modeling） | 設計資料形狀讓非法值根本無法被建構出來。非空陣列用 `[T, ...T[]]`、偶數長度用 `[T, T][]`、區間用 `start` 加 `duration`。不要靠執行期防護，也不要空想精煉型別（refinement types）。 |
| 最簡全函式型別（Simplest total type） | 只要 `T[]` 上的每個操作都保持全定義（total），就維持用 `T[]`。只有在寬鬆型別逼出 `!`、轉型或「絕不該發生」的 throw 時，才強化成 `NonEmpty<T>`。 |
| 用 `unknown` 取代 `any` | 外部資料一律是 `unknown`。 |
| Schema 優先於手寫守衛 | 在手寫逐屬性檢查的型別守衛之前，先用儲存庫既有的執行期 schema 函式庫，並從 schema 推導型別（例如 `z.infer`）。 |
| 禁用 `as` 轉型 | 每一個 `as` 都是等著引爆的執行期崩潰。只有在驗證之後才能轉型。 |
| 型別縮窄階層 | 辨別欄位 switch > `in` 運算子 > `typeof`／`instanceof` > 使用者自訂型別守衛 > `as`。 |
| 型別守衛（Type guards） | 必須真正驗證它所宣稱的內容。說謊的守衛比 `as` 更糟，因為 bug 會藏在一個看似安全的名稱後面。命名為 `isX` 或 `hasX`。 |
| 窮盡性檢查（Exhaustiveness） | 在 default 分支內嵌 `const _exhaustive: never = x;`，讓新增變體時由編譯器直接報錯。 |
| 用 `satisfies` 取代 `as` | 驗證值符合型別，同時不放寬字面值型別。 |
| 邊界驗證（Boundary validation） | 在資料進入邊界時解析成具名領域型別。`Record<string, unknown>`（無論怎麼拼寫）止步於該解析處。內部則信任型別。見 **boundary-discipline** 原則技能。 |
| 從既有型別衍生（Schema-derived types） | 在宣告新的 interface 之前，先考慮 `Pick`／`Omit`／`Parameters`／`ReturnType`／`Awaited`／`typeof`。 |
| 物件參數（Object args） | 傳遞物件而非位置參數，讓參數順序自我說明。熱路徑（逐幀渲染、tokenizer、parser）可略過。 |
| 真實測試（Real tests） | 能實際執行的就不要 mock。優先使用框架提供的真實測試原語並搭配洩漏／資源釋放檢查，UI 則在執行中的建置裡驗證。只 mock 無法在本機執行的部分。 |
| 結構化遙測（Structured telemetry） | 優先使用結構化日誌診斷，附上足夠從單一 id 除錯的上下文。正式交付程式碼中禁止 `console.log`。 |

範例：`references/patterns.md`。
