# TypeScript 模式

`SKILL.md` 中每項規則的程式碼範例。底層原則是與語言無關的，請參閱 **type-system-discipline** 與 **boundary-discipline** 原則技能。

## 品牌型別（Branded types）

替基本型別加上品牌標記，使其無法被混用。在邊界處驗證一次，下游程式碼即可信任該型別。

```ts
type AgentId = string & { readonly __brand: "AgentId" };

function isAgentId(input: string): input is AgentId {
  return isUUID(input);
}

function parseAgentId(input: string): AgentId {
  if (!isAgentId(input)) throw new Error(`Invalid agent id: ${input}`);
  return input;
}

function focusAgent(id: AgentId): void {
  /* 輸入已受信任 */
}
```

請遵循 `readonly __brand: 'X'` 的結構，不要發明新的慣例。

## 辨識聯集（Discriminated unions）

以字面辨識欄位為各變體建模。每個變體共用同一個欄位名稱，且各變體的值皆唯一，因此無法表示不可能的組合。

```ts
// 不要這樣做。布林值加上選填欄位會允許矛盾狀態存在。
type DiffState = { loading: boolean; diff?: GitDiff; error?: string };

// 應該這樣做。只有合法狀態能夠存在。
type DiffState =
  | { kind: "loading" }
  | { kind: "ready"; diff: GitDiff }
  | { kind: "error"; error: string };
```

選定一個辨識欄位名稱（`kind`、`type`、`tag`）並前後一致地使用。

## 建構式建模（Constructive modeling）

由全部合法的部分組合出型別，而不是對寬鬆的型別加上執行期檢查來限制它。

非空陣列，透過可變長度元組表示：

```ts
type NonEmpty<T> = [T, ...T[]];

// 不要這樣做：使用 T[] 並迫使每個呼叫端重複檢查長度
function pickWinner(entries: string[]): string {
  if (entries.length === 0) throw new Error("no entries");
  return entries[Math.floor(Math.random() * entries.length)];
}

// 應該這樣做：該型別不可能存在空值
function pickWinner(entries: NonEmpty<string>): string {
  return entries[Math.floor(Math.random() * entries.length)];
}
```

當收到一般的 `T[]` 時，使用守衛函式縮窄一次，之後這個事實就會隨型別一路傳遞：

```ts
const isNonEmpty = <T>(arr: T[]): arr is NonEmpty<T> => arr.length > 0;
```

偶數長度，以成對元組表示：

```ts
type Pairs<T> = [T, T][];
```

時間區間，以起點加上持續時間表示：

```ts
// 不要這樣做：靠註解維護不變條件
type TimeRange = { start: Date; end: Date }; // start <= end

// 應該這樣做：無法寫出負區間；需要時再推導出 end
type TimeRange = { start: Date; durationMs: number };
```

讓 `durationMs` 保持為普通的 `number`。只有在原始數字可能被誤傳到預期持續時間的位置時，才依「品牌型別」的做法加上品牌標記，而非反射性地加上。選擇能讓非法狀態無法被建構的表示法，再於其上提供所需的讀取方式（例如 `pairs.flat()`、輔助函式 `rangeEnd()`）。

## 最簡全函式型別（Simplest total type）

不要把所有型別都無差別地強化。當每個操作對 `T[]` 都是全函式（total）時，就保留 `T[]`：

```ts
const sum = (xs: number[]) => xs.reduce((a, b) => a + b, 0); // [] 的結果是 0，沒問題
```

當寬鬆的型別迫使你在呼叫處對編譯器說謊時，才進行強化。常見徵兆包括 `!`、`arr[0] as T`，以及「這不應該發生」的 `throw`：

```ts
// 不要這樣做：把部分性（partiality）偷渡過編譯器
function newestSession(sessions: Session[]): Session {
  return sessions.at(0)!;
}

// 應該這樣做：強化輸入型別，斷言自然消失
function newestSession(sessions: NonEmpty<Session>): Session {
  return sessions[0];
}
```

將回傳結果放寬為 `Session | undefined` 是另一種全函式簽章。

## 用 `unknown` 取代 `any`

外部資料一律為 `unknown`，使用前必須先縮窄。

```ts
// 不要這樣做
function handle(input: any) {
  return input.foo.bar;
}

// 應該這樣做
function handle(input: unknown) {
  if (typeof input === "object" && input !== null && "foo" in input) {
    // 已縮窄；編譯器會驗證存取
  }
}
```

外部來源包括 RPC 酬載、`JSON.parse`、`postMessage`、IPC、檔案內容、環境變數與資料庫結果。

## 優先使用 Schema，而非手寫守衛函式

在為外部資料手寫逐屬性檢查的型別守衛之前，先尋找儲存庫既有的執行期 schema 函式庫與現有 schema。讓單一 schema 負責驗證，並從中推導出 TypeScript 型別。切勿同時維護一份 schema、一個重複的 interface 與一個守衛函式，以免彼此漂移脫節。

```ts
import { z } from "zod";

const UserSchema = z.object({
  id: z.string().uuid(),
  role: z.enum(["admin", "member"]),
});

type User = z.infer<typeof UserSchema>;

function parseUser(input: unknown): User {
  return UserSchema.parse(input);
}
```

當失敗屬於預期分支時，使用 `safeParse`。若儲存庫使用其他 schema 函式庫，請使用對應的型別推導工具。不要為了一個守衛函式就引入新的 schema 相依套件。此規則優先採用程式碼庫已經信任的 schema 系統。

## 禁止使用 `as` 轉型

每一個 `as` 都是一次潛在的執行期當機。只有在型別系統已經驗證過該斷言之後才能轉型。

```ts
import { z } from "zod";

// 不要這樣做
const user = data as User;

// 不要這樣做
function isUser(data: unknown): data is User {
  return typeof data === "object" && data !== null && "id" in data;
}

// 應該這樣做
const userSchema = z.object({ id: z.string(), name: z.string() });
type User = z.infer<typeof userSchema>;

function parseUser(data: unknown): User {
  return userSchema.parse(data);
}
```

當先有型別時，為驗證器標註它所證明的型別。這樣編譯器就會拒絕證明範圍小於該型別的驗證器。若將下方物件中的 `name` 移除，指派就會編譯失敗。

```ts
type User = { id: string; name: string };

const userSchema: z.ZodType<User> = z.object({ id: z.string(), name: z.string() });
```

重構現有程式碼以移除 `as` 時，先找出 TypeScript 無法推論的原因：

- 缺少辨識欄位：補上一個，改用辨識聯集。
- 來源型別過寬（例如 `Record<string, unknown>`）：將其縮窄。
- 未定型邊界：使用負責該結構的 schema 進行解析。僅在沒有現有 schema 時才新增。
- 確實無法在型別系統表達：使用品牌型別或 `satisfies`。

## 縮窄層級（Narrowing hierarchy）

由最佳到最後手段依序為：

1. **辨識聯集的 `switch` / `if`。** 編譯器會自動縮窄。
2. **`in` 運算子。** `"key" in obj` 會縮窄至包含該鍵的變體。
3. **`typeof` / `instanceof`。** 適用於基本型別與類別實例。
4. **使用者自訂型別守衛。** 當上述方式不足時使用。
5. **`as` 轉型。** 僅能在驗證之後使用。

```ts
function area(s: Shape): number {
  if ("radius" in s) return Math.PI * s.radius ** 2; // 縮窄為 circle
  return s.width * s.height; // 縮窄為 rect
}
```

## 型別守衛（Type guards）

型別守衛必須真正驗證其宣稱的條件。說謊的守衛比 `as` 更糟糕。

```ts
function isCircle(s: Shape): s is Shape & { kind: "circle" } {
  return s.kind === "circle";
}
```

盡可能優先使用辨識欄位縮窄。

## 窮舉檢查（Exhaustiveness）

在 `default` 分支中，將辨識目標指派給型別為 `never` 的區域變數。

```ts
// 回傳值的 switch
function area(s: Shape): number {
  switch (s.kind) {
    case "circle":
      return Math.PI * s.radius ** 2;
    case "rect":
      return s.width * s.height;
    default: {
      const _exhaustive: never = s;
      return _exhaustive;
    }
  }
}

// 不回傳值的 switch
function handle(s: Shape): void {
  switch (s.kind) {
    case "circle":
      drawCircle(s);
      break;
    case "rect":
      drawRect(s);
      break;
    default: {
      const _exhaustive: never = s;
      void _exhaustive;
    }
  }
}
```

回傳值的 `switch` 採用 `return` 風格，陳述式 `switch` 採用 `void` 風格。

## 用 `satisfies` 取代 `as`

`satisfies` 會在不放寬字面型別的前提下進行驗證。

```ts
// 不要這樣做。會放寬型別，遺失字面型別。
const config = { theme: "dark", cols: 3 } as Config;

// 應該這樣做。同時驗證並保留字面型別。
const config = { theme: "dark", cols: 3 } satisfies Config;
// config.theme 的型別是 "dark"（字面型別），而非 string
```

## 邊界驗證（Boundary validation）

在資料進入邊界時驗證一次，進入內部後便信任型別。請參閱 **boundary-discipline** 原則技能。

- **傳輸格式**（proto、JSON-RPC）：以 `ignoreUnknownFields` 解析，使向前相容的變更不會破壞舊版用戶端。
- **持久化 JSON：** 使用帶版本號的資料結構，並在解析外層加上 `try/catch`。
- **不要在呼叫鏈深處重複驗證**。

## 從 Schema 推導型別

當 `.proto`、OpenAPI 規格、GraphQL schema 或資料庫遷移檔已經定義了資料結構時，請從產生的型別推導，而不要重複定義。

```ts
// 不要這樣做。重複定義結構，schema 變更時會發生漂移。
type CheckSummary = {
  totalCount: number;
  checks: { name: string; status: string }[];
};
function renderChecks(s: CheckSummary) {
  /* ... */
}

// 應該這樣做。從產生的 schema 型別推導。
import type { ChecksMessage } from "<generated module>";
function renderChecks(s: Pick<ChecksMessage, "totalCount" | "checks">) {
  /* ... */
}
```

在撰寫新的 `interface` 之前，先考慮使用 `Pick`、`Omit`、`Parameters`、`ReturnType`、`Awaited`、`typeof`。

## 物件參數（Object args）

```ts
// 不要這樣做。把兩個參數對調仍然能編譯通過。
openFile(uri, {
  startLineNumber: 10,
  startColumn: 1,
  endLineNumber: 10,
  endColumn: 1,
});

// 應該這樣做。與順序無關，且具自我說明性。
openFile({
  uri,
  selection: {
    startLineNumber: 10,
    startColumn: 1,
    endLineNumber: 10,
    endColumn: 1,
  },
});
```

在熱路徑上略過此做法：逐幀渲染、詞法分析器（tokenizer）、解析器（parser），或任何記憶體配置成本重要的緊密迴圈。
