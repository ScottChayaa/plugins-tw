---
name: statechart
description: "以 TLC 檢查 TLA+ 模型或檢查 Lean 4 證明，並繪製成 Mermaid 圖表。為 TLA+ 回報最短錯誤路徑，並為 Lean 4 回報白話引理圖、證明樹、缺口、失敗步驟、原生程式碼與自訂公理。用於 /statechart。"
disable-model-invocation: true
---

# 狀態圖（Statechart）

以操作者的語言，畫出 TLA+ 系統如何在狀態之間轉換，或 Lean 4 證明如何運作。

## 執行

`scripts/statechart` 會使用 Node 22.18 至 22.x、Node 23.6 以上、Bun 1.1.5 以上或 Deno 2.0 以上執行 `scripts/statechart.ts`。在原生 Windows 上，使用 Node 22.18 至 22.x 或 Node 23.6 以上執行 `node --disable-warning=ExperimentalWarning <skill dir>/scripts/statechart.ts`。第一個位置參數決定採用 TLA+ 或 Lean 4 模式。兩種模式下 `--out DIR` 都必須是新目錄或空目錄。

### TLA+ 模型

在儲存庫之外的暫存資料夾工作，撰寫 TLA+ 規格與其設定檔，然後執行：

```sh
<skill dir>/scripts/statechart SPEC.tla [--config FILE] [--view FILE] [--out DIR]
```

第一次執行 TLA+ 會透過 mise 安裝 TLC 與 Java，需要網路連線。`--tactics` 僅適用於 `.lean` 檔案，傳給 `.tla` 輸入會以退出碼 2 結束。

### Lean 4 證明

針對鎖定在 Lean `v4.34.1` 的 `.lean` 檔案，或沒有 `lean-toolchain` 的獨立 `.lean` 檔案執行：

```sh
<skill dir>/scripts/statechart FILE.lean THEOREM [--view FILE] [--tactics] [--out DIR]
```

- `THEOREM` 接受完整宣告名稱，或在 `FILE.lean` 中唯一的點分隔後綴。不安全（unsafe）宣告與非定理定義會以退出碼 2 結束。
- 將 `--out` 指向儲存庫之外的暫存資料夾，讓圖表不留在你的 checkout 中。未指定 `--out` 時，輸出會寫入 `FILE.lean` 旁的 `<short-theorem>-proof`。
- `--view FILE` 將白話檢視模組套用到 `lemmas.mmd` 與 `proof.mmd`。
- `--tactics` 會在 `proof.mmd` 方框內顯示原始 Lean 策略（tactic）行。
- `--config` 僅適用於 TLA+ 規格，傳給 `.lean` 輸入會以退出碼 2 結束。
- 工具鏈查詢順序為 `LEAN_SYSROOT`，接著是從套件根目錄在 `PATH` 中尋找 `lean` 與 `lake`，最後是鎖定 `v4.34.1` 的 `mise` `http:lean` 安裝。每個解析出的二進位檔都必須回報 `v4.34.1`，其他任何鎖定版本都會以退出碼 2 結束。
- 在 Lake 套件上執行會就地呼叫 `lake setup-file`。`lake setup-file` 會寫入已被 git 忽略的 `.lake/` 資料夾，且當套件沒有 `lake-manifest.json` 時可能會建立它。請先將 Lake 套件複製到暫存資料夾，讓 `.lake/` 不會留在你的 checkout 中。

## TLA+ 工作流程

### 撰寫規格

- 將操作者同意的每一條規則寫成 `INVARIANT`。一條規則可以檢查畫面、結果、儲存值或訊息。補上規則所需的任何變數，且絕不為了讓規則成立而削弱它。
- 將 `Next` 寫成多個動作的析取（disjunction），例如 `YouPressPlay \/ YouPressStop`。否則 TLC 會把每個步驟都命名為 `Next`。
- 沒有往外步驟的狀態會違反 `NoDeadlock`，即使它是合法的結束狀態。若某條 `INVARIANT` 或 `PROPERTY` 已經使用了 `NoDeadlock`，規則名稱會改為 `CHECK_DEADLOCK`。請在 `Next` 加入一個結束狀態的空操作動作，例如 `Done == phase \in {"paid", "failed"} /\ UNCHANGED vars`，並在 `step()` 中幫它加上標籤。

### 選擇 TLA+ 圖表

將操作者的狀態標籤、箭頭標籤、階段、顏色與標題放入 `--view FILE` 模組中。它匯出的 `state(vars)` 決定圖表形狀：

- 回傳字串會畫出平面圖表：`export const state = (v) => (v.paid ? "Paid" : "Paying");`
- 回傳陣列會畫出父子狀態：`export const state = (v) => v.main.split(".");`
- 回傳物件會為每個鍵畫出一個平行區域：`export const state = (v) => ({ Playback: v.playback, Volume: v.volume });`

用操作者看得見或在意的用語來標示狀態，例如「Paying」或「Lease held, write pending」，不要出現變數名稱。在 `vars` 中，TLA+ 序列是以 1 為起點索引的物件，因此 `v.pc[1]` 對應 `pc[1]`。集合（set）則是陣列。

匯出 `step(action, from, to)`，依據 TLC 動作名稱與轉換前後的 `vars` 為箭頭加上標籤。寫出操作者看到的事件，例如「you press play」或「the connect fails」，不要出現程式碼或 TLA+ 動作名稱。當兩個動作產生相同的圖表轉換時，給它們相同標籤讓它們共用同一條箭頭。

當某個步驟需要前置條件時，用操作者的語言以方括號附在後面，例如 `you press play [while the file loads]`。在平行區域圖表中，省略其他區域的方括號。指令會自動加上其他區域的條件（例如 `[when Offline]`），而自訂方括號會覆寫它們。當未標示的值決定目標狀態時，在標籤中寫出結果，例如「the roster read fails」。

檢視模組也可以匯出三個選用屬性：

- `group(vars)` 回傳階段名稱。當一個圖表狀態背後的模型狀態屬於不同群組時，該狀態不會上色。
- `colors` 將每個群組名稱對應到 `blue`、`orange`、`purple`、`yellow`、`teal`、`tan` 或 `pink`。
- `title` 設定圖表標題。

讓 `state()`、`group()` 與 `step()` 只相依於它們的參數。指令對每個模型狀態最多只呼叫一次 `state()` 與 `group()`，對每個步驟最多只呼叫一次 `step()`，並將結果同時重用於圖表與 `report.md`。

圖表會省略停留在同一個狀態標籤內的步驟。當操作者必須看見這類步驟時，將該標籤拆分開來。

目標是控制在 20 條箭頭以內。先粗化 `state()` 標籤。合併行為相同的數值，並刪去操作者不需要的細節（例如回傳後不改變任何事的進行中呼叫）。保留每一個錯誤路徑上的狀態與每一個標記。絕不要把 `breaks` 狀態變成 `mayBreak`，也不要合併違反不同規則的狀態。若圖表依然過於雜亂，針對不需要的步驟（例如全域重設或重複箭頭）從 `step()` 回傳 `null`。隱藏步驟時，遵守四條規則：

- 保持每個圖表狀態都能從起始狀態沿著箭頭抵達。
- 為每個在模型中能往下走一步的圖表狀態保留至少一條往外箭頭。
- 要嘛隱藏某條箭頭背後的所有步驟，要嘛全不隱藏，避免縮小它的條件範圍。
- 在交接說明中列出被隱藏的步驟。

### 閱讀 TLA+ 報告

- 當某個圖表狀態背後的每一個模型狀態都違反規則時，它會標記為 `breaks`；若只有部分違反，則標記為 `mayBreak`。圖例（Legend）會依標記列出違反的規則，並將多條規則合併在同一標記上，因此在交接說明中要講清楚哪個狀態違反哪條規則。在平行區域圖表中，當包含某狀態的所有區域狀態組合都可能違反規則時，該狀態會獲得標記。當某個組合可能違反規則且其中沒有任何狀態帶有標記時，該組合中的每個狀態都會獲得標記。
- TLC 會在已違反規則的狀態之後繼續探索，因此圖表會包含錯誤後狀態，且無界模型可能永遠跑不完。請保持常數精小或加上 `CONSTRAINT`。
- 使用 `VIEW` 或 `SYMMETRY` 時，TLC 會將等價狀態摺疊為單一代表狀態。箭頭可能指向該代表狀態而非該步驟實際抵達的狀態，`report.md` 會在這種情況發生時註明。
- TLC 會檢查超出 `CONSTRAINT` 或 `ACTION_CONSTRAINT` 邊界之狀態上的規則，但不會繼續探索它們，也不會檢查它們是否死結。只有在最短錯誤路徑結束於該處時，圖表才會繪製越界狀態，且 `report.md` 會給出該路徑。TLC 也會在被 `ACTION_CONSTRAINT` 排除的步驟之後檢查規則，即使有另一條路徑能到達下一個狀態。只有在最短錯誤路徑以該步驟作結時，圖表才會繪製被排除的步驟。
- 指令會以單一工作執行緒對原始設定檔執行 TLC。當某條規則被違反時，它會移除該規則並重跑 TLC，直到沒有規則被違反為止。第一次違規之後的重跑會在 100,000 個不同狀態時停止。若某次重跑撞到該上限或因錯誤中止，`report.md` 會在「Rules not checked」下條列被跳過的規則，而圖表不對它們加標記。那些規則可能成立也可能被違反。請從設定檔移除已違反的規則或縮小模型來檢查它們。由於上限模組會改變 TLC 的變數順序，`PROPERTY` 重跑可能會回傳不同的反例。
- `tlc.out` 保存針對原始設定檔執行 TLC 的輸出。當圖表省略了某條違規規則的錯誤路徑時，`tlc-RULE.out` 會保存找到該路徑的那次執行輸出。當 Java 搭配 `-XX:+UseParallelGC` 執行且 TLC 重複輸出第一條警告時，`tlc.out` 只會記錄該警告一次，因為 TLC 在 `-tool` 輸出中會省略重複項目。

## Lean 4 工作流程

單次執行會對 `FILE.lean` 進行一次展開（elaborate），並將最多四個檔案寫入 `--out`：

- `lemmas.mmd` 繪製定理相依性 `flowchart TD`，上限 60 個節點。每個引理上方先顯示其文件註解摘要（於單字或子句邊界截斷），下方顯示其短名稱，且圖例註明 `Arrows mean uses`。實線邊僅跨越編譯器輔助項目；虛線 `via def` 邊跨越使用者定義、opaque 或歸納型別（inductives）；粗邊則追蹤最短未證明路徑。
- 當定理包含策略步驟時，`proof.mmd` 繪製證明樹 `flowchart TD`，上限 40 個區塊。方框省略型別與繫結器前導，並從巢狀分支中剝除重複的父層前綴（如 `mp.`）。它會將標準 Lean 案例標籤 `mp`、`mpr`、`inl`、`inr`、`zero`、`succ`、`nil`、`cons`、`true` 與 `false` 轉譯為白話英文。不加 `--tactics` 時，方框省略原始策略腳本，只顯示主張、新增的區域假設、呼叫的引理與結果：`Proven`、`Unproven gap (sorry)`、`Failing step`、`Open goal` 或 `Depends on unproven gap`。
- `report.md` 列出稽核判定、最短未證明路徑、完整公理清單、每個區塊未截斷的假設／目標／策略腳本、引理敘述，以及限定在目標定理範圍內的 Lean 診斷訊息。
- `facts.json` 存放來自 `scripts/lean/Extract.lean` 的 `format: 1` JSON。

### 撰寫 Lean 4 檢視

在 `--view FILE` 模組中放入白話標題、主張摘要、群組名稱與分支描述：

- `title` 可以是字串或 `{ lemmas?: string, proof?: string }`。
- `lemma(info)` 回傳白話字串、`{ label, group?, hide? }`、回傳 `null` 以隱藏乾淨的輔助引理，或回傳 `undefined`。
- `group(info)` 回傳白話子圖標題以取代原始模組名稱，或回傳 `null`／`undefined`。
- `branch(info)` 為證明樹節點回傳白話字串或 `{ label, detail? }`。`info` 帶有穩定的 `id` 值（例如 `"root"` 與 `"root.0"`），外加 `goal`、`newHyps`、`tactics`、`lemmas`、`status`、`caseTag`、`rawCaseTag`、`depth`、`isRoot`、`isLeaf` 與 `times`。當 `times > 1` 摺疊具有不同目標的分支時，`info.goal` 為 `""` 且 `info.newHyps` 為空。
- `caseLabel(tag, info)` 為拆分分支回傳白話邊標籤，或回傳 `undefined`。

編譯器強制執行三條健全性規則：

- 檢視絕不能隱藏目標定理、任何含有 `sorry` 或失敗步驟的節點、任何自訂公理、任何原生計算節點，或任何相依於未證明缺口或公理的引理。若檢視試圖隱藏其中任何一項，指令會以退出碼 2 結束。
- 檢視絕不能更改信任等級，或把未證明分支變成綠色。狀態類別、紅色或琥珀色形狀、粗邊與信任徽章一律來自 Lean 事實。
- 當檢視隱藏一個乾淨的輔助引理時，編譯器會跨過它橋接遞移相依邊、保留所有公理以確保 `checkAxioms` 仍與 `Lean.collectAxioms` 一致，並在圖表圖例與 `report.md` 中記錄隱藏數量。

### 退出碼與信任邊界

- 退出碼 `0` 表示封閉證明，最多只使用了 `propext`、`Classical.choice` 與 `Quot.sound`。
- 退出碼 `1` 表示稽核發現：`sorry`、目標定理中的失敗步驟、未關閉的目標、未經檢查的原生程式碼（例如 `native_decide` 或 `Lean.ofReduceBool`），或自訂公理。
- 退出碼 `2` 表示無效參數、錯誤的 `--view` 匯出或健全性違規、不支援的 Lean 鎖定版本、帶有 `module` 標頭的檔案、缺少或有歧義的定理，或 `checkAxioms`／`checkTree` 不變量失敗。
- 退出碼 `130` 或 `143` 表示 `SIGINT` 或 `SIGTERM` 終止了執行、結束工作程序群組且未寫入任何檔案。

策略擷取會展開套件程式碼，因此 Lean 圖表是用來解釋證明的，不能取代獨立建置或公理驗證關卡。

## 顯示圖表

以 `mermaid` 程式碼區塊顯示 TLA+ 的 `chart.mmd`，或 Lean 4 的 `lemmas.mmd`（優先顯示）與作為選用下鑽的 `proof.mmd`。

針對 TLA+，圖表預算為 TLC 在原始設定檔下計算的 500 個狀態。超過 500 個狀態時，指令只會繪製錯誤路徑，且若沒有規則被違反則不會寫出 `chart.mmd`。它依然會檢查每條規則，並在 `report.md` 提供狀態數與每條錯誤路徑。縮小模型即可繪製完整圖表。

當操作者要求圖片，或圖表太大難以文字閱讀時，依照 `references/render.md` 使用 Pele 渲染圖表。除非操作者要求，否則不要使用其他渲染器。

## 交接

提供操作者每張圖表、其 Mermaid 文字，以及能將檔案重新產生到新 `--out` 資料夾的指令。

- 針對 TLA+，為每個 bug 加上一行，包含規則名稱、操作者對該規則的描述句子，以及 `report.md` 中的編號路徑。說明模型省略了什麼，以及被 `--view` 隱藏的任何步驟。
- 針對 Lean 4，以白話引理圖 `lemmas.mmd` 開頭，並附上 `proof.mmd` 作為選用下鑽。列出每條未證明路徑與 `report.md` 中的退出判定，並註明被 `--view` 隱藏的任何輔助引理。

當 TLA+ 模型描述的是真實程式碼時，將每條錯誤路徑以測試或即時重現的方式對真實程式碼重播，每個動作一步。若該 bug 並未發生，將模型視為有誤，直到你證明並非如此。
