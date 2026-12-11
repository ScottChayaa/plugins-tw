# pstack 逐字中文翻譯修訂紀錄

## 基準資訊

- **原版倉庫**：`/home/scott/github/plugins`
- **基準 Commit**：`8b41f6814e682e6c9614ab8537724a0dc72bdc3a`（`8b41f681`）
- **原版 Commit 日期**：2026-12-10 14:16:56 -0800
- **原版 Commit 訊息**：Merge pull request #1500 from cursor/add-podtyper-plugin
- **最後同步日期**：2026-12-11
- **目前進度**：全部完成（91 / 91 份文件：第一批 60 個 `SKILL.md` + 第二批 31 份劇本與參考文件；另有 43 個測試夾具檔標記為免翻譯）

## 差異檢查方式

原版倉庫執行 `git pull` 後，於本倉庫根目錄執行：

```bash
./scripts/check-sync.sh        # 列出自基準 Commit 以來有異動的檔案
./scripts/check-sync.sh --diff # 檢視完整行級差異
```

## 修訂紀錄（Changelog）

| 日期 | 版本／批次 | 原版 Commit | 變更說明 |
| --- | --- | --- | --- |
| 2026-12-11 | 第一批（初始翻譯） | `8b41f681` | 完成 `pstack/skills/` 全部 60 個 `SKILL.md`（36 個功能性 skill + 24 個原則 skill）逐字繁體中文翻譯，並建立差異檢查腳本 |
| 2026-12-11 | 第二批（附屬文件） | `8b41f681` | 完成 31 份附屬文件逐字翻譯（`poteto-mode` 22 套劇本、`worker.md`、`bugbot-triage.md` 及 7 份參考文件）；將 43 個 `statechart/scripts/test/` 測試夾具檔歸類為免翻譯 |

## 已翻譯檔案清單（第一批：60 個 `SKILL.md`）

| 檔案路徑 | 原版 Blob Hash | 原文行數 | 譯文行數 | 狀態 |
| --- | --- | ---: | ---: | --- |
| `pstack/skills/architect/SKILL.md` | `0c1a1338ff46` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/arena/SKILL.md` | `e908a7c6221c` | 48 | 48 | ✅ 已同步 |
| `pstack/skills/automate-me/SKILL.md` | `d22dd320f063` | 104 | 103 | ✅ 已同步 |
| `pstack/skills/benchmark-checklist/SKILL.md` | `88546fa684c0` | 39 | 39 | ✅ 已同步 |
| `pstack/skills/blast-radius/SKILL.md` | `1f5c95140597` | 50 | 50 | ✅ 已同步 |
| `pstack/skills/bro/SKILL.md` | `b1701b778639` | 7 | 7 | ✅ 已同步 |
| `pstack/skills/correct/SKILL.md` | `c45e06f48a09` | 32 | 32 | ✅ 已同步 |
| `pstack/skills/create-formal-verification-skill/SKILL.md` | `92f7aa4fa966` | 43 | 43 | ✅ 已同步 |
| `pstack/skills/create-verification-skill/SKILL.md` | `140d033a001e` | 44 | 44 | ✅ 已同步 |
| `pstack/skills/figure-it-out/SKILL.md` | `625a53c4d8be` | 52 | 52 | ✅ 已同步 |
| `pstack/skills/how/SKILL.md` | `dbddbecf2a91` | 21 | 21 | ✅ 已同步 |
| `pstack/skills/in-your-own-words/SKILL.md` | `4b2a476a9017` | 7 | 7 | ✅ 已同步 |
| `pstack/skills/interrogate/SKILL.md` | `169f5b478f4c` | 31 | 31 | ✅ 已同步 |
| `pstack/skills/ketchup-video/SKILL.md` | `c0c614288dea` | 29 | 29 | ✅ 已同步 |
| `pstack/skills/ketchup/SKILL.md` | `9eef27f92f80` | 43 | 43 | ✅ 已同步 |
| `pstack/skills/maintain-formal-verification-skill/SKILL.md` | `5d2f7f2228a3` | 58 | 58 | ✅ 已同步 |
| `pstack/skills/maintain-verification-skill/SKILL.md` | `a2680b91fead` | 39 | 39 | ✅ 已同步 |
| `pstack/skills/make-bot-ui/SKILL.md` | `446342ca35a4` | 115 | 114 | ✅ 已同步 |
| `pstack/skills/no-comments/SKILL.md` | `1789564454c6` | 24 | 24 | ✅ 已同步 |
| `pstack/skills/no-prose/SKILL.md` | `fb8360ac7592` | 46 | 46 | ✅ 已同步 |
| `pstack/skills/poteto-help/SKILL.md` | `62d7b73db530` | 165 | 165 | ✅ 已同步 |
| `pstack/skills/poteto-mode/SKILL.md` | `82a1941713eb` | 110 | 110 | ✅ 已同步 |
| `pstack/skills/principle-attack-the-premise/SKILL.md` | `5ee25b02e701` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/principle-boundary-discipline/SKILL.md` | `95b2209ce7d1` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/principle-build-the-lever/SKILL.md` | `8f9b5a931b10` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/principle-encode-lessons-in-structure/SKILL.md` | `4a96f77fe70e` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/principle-exhaust-the-design-space/SKILL.md` | `395a0839126b` | 9 | 9 | ✅ 已同步 |
| `pstack/skills/principle-experience-first/SKILL.md` | `5ea51741302c` | 19 | 19 | ✅ 已同步 |
| `pstack/skills/principle-explain-the-number/SKILL.md` | `7ff00fcf8805` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/principle-fix-root-causes/SKILL.md` | `b5e41168eb59` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/principle-foundational-thinking/SKILL.md` | `4571b23e34a5` | 13 | 13 | ✅ 已同步 |
| `pstack/skills/principle-guard-the-context-window/SKILL.md` | `0a1d3cfcf453` | 12 | 12 | ✅ 已同步 |
| `pstack/skills/principle-laziness-protocol/SKILL.md` | `016c3c7c8dff` | 10 | 10 | ✅ 已同步 |
| `pstack/skills/principle-make-operations-idempotent/SKILL.md` | `7c61fe4b203b` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/principle-migrate-callers-then-delete-legacy-apis/SKILL.md` | `57ddd7b27d06` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/principle-minimize-reader-load/SKILL.md` | `19dd4876d6e9` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/principle-model-the-domain/SKILL.md` | `88ba012f47bd` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/principle-never-block-on-the-human/SKILL.md` | `4f59bdc69f79` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/principle-outcome-oriented-execution/SKILL.md` | `c49be0bc7478` | 21 | 21 | ✅ 已同步 |
| `pstack/skills/principle-prove-it-works/SKILL.md` | `1c293b3c3ad0` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/principle-redesign-from-first-principles/SKILL.md` | `5ca5246cbb0f` | 16 | 16 | ✅ 已同步 |
| `pstack/skills/principle-separate-before-serializing-shared-state/SKILL.md` | `6a4c3b876b69` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/principle-sequence-verifiable-units/SKILL.md` | `3998185a29f2` | 13 | 13 | ✅ 已同步 |
| `pstack/skills/principle-subtract-before-you-add/SKILL.md` | `b8740ba6f069` | 18 | 18 | ✅ 已同步 |
| `pstack/skills/principle-test-behavior-not-implementation/SKILL.md` | `094b9427aa64` | 16 | 16 | ✅ 已同步 |
| `pstack/skills/principle-type-system-discipline/SKILL.md` | `852aab034024` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/recall/SKILL.md` | `a4ce69d25167` | 35 | 35 | ✅ 已同步 |
| `pstack/skills/reflect/SKILL.md` | `e7bcc3aa1817` | 17 | 17 | ✅ 已同步 |
| `pstack/skills/reframe/SKILL.md` | `57a219851a93` | 16 | 16 | ✅ 已同步 |
| `pstack/skills/setup-pstack/SKILL.md` | `7358536071ed` | 80 | 80 | ✅ 已同步 |
| `pstack/skills/sharpen/SKILL.md` | `2a03402b7040` | 16 | 16 | ✅ 已同步 |
| `pstack/skills/show-me-your-work/SKILL.md` | `bf64d5de06ef` | 82 | 82 | ✅ 已同步 |
| `pstack/skills/statechart/SKILL.md` | `700c456cc9d6` | 138 | 138 | ✅ 已同步 |
| `pstack/skills/swarm/SKILL.md` | `cf1deb77e2c7` | 41 | 41 | ✅ 已同步 |
| `pstack/skills/tdd/SKILL.md` | `ca6f24c96300` | 42 | 42 | ✅ 已同步 |
| `pstack/skills/teach/SKILL.md` | `6146b65c4543` | 21 | 21 | ✅ 已同步 |
| `pstack/skills/technical-writing/SKILL.md` | `6f53776d9350` | 70 | 70 | ✅ 已同步 |
| `pstack/skills/typescript-best-practices/SKILL.md` | `e1e5aa7c97ed` | 31 | 31 | ✅ 已同步 |
| `pstack/skills/unslop/SKILL.md` | `583fe48499c8` | 40 | 40 | ✅ 已同步 |
| `pstack/skills/why/SKILL.md` | `99397830ddc1` | 9 | 9 | ✅ 已同步 |

## 已翻譯檔案清單（第二批：31 份劇本與參考文件）

| 檔案路徑 | 原版 Blob Hash | 原文行數 | 譯文行數 | 狀態 |
| --- | --- | ---: | ---: | --- |
| `pstack/skills/create-verification-skill/references/feature-map-example/README.md` | `fb64570cfab3` | 47 | 47 | ✅ 已同步 |
| `pstack/skills/create-verification-skill/references/feature-map-example/create-note.md` | `21357566b692` | 39 | 39 | ✅ 已同步 |
| `pstack/skills/create-verification-skill/references/feature-map-example/search.md` | `1f8e57d3aaf1` | 45 | 45 | ✅ 已同步 |
| `pstack/skills/poteto-help/references/prompting.md` | `6b72b2e6081f` | 51 | 51 | ✅ 已同步 |
| `pstack/skills/poteto-help/references/recipes.md` | `e2cebc3e0fb8` | 53 | 53 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/authoring-a-skill.md` | `8c5a55a44f5e` | 12 | 12 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/autonomous-run.md` | `853f9ecad253` | 13 | 13 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/autopilot-full.md` | `be91d5ac4108` | 25 | 25 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/autopilot-stack.md` | `2cca41205ce5` | 8 | 8 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/babysit.md` | `0685ac21d6a8` | 10 | 10 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/bug-fix.md` | `0e9e734ed6e9` | 15 | 15 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/eval.md` | `89d25f58f342` | 25 | 25 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/feature.md` | `27d76a56eb07` | 21 | 21 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/hillclimb.md` | `dbcff8f923ea` | 21 | 21 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/investigation.md` | `854d56f69388` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/multi-phase-plan.md` | `8ddcfc7aec9a` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/opening-a-pr.md` | `e7367ed4cc37` | 9 | 9 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/pause-safely.md` | `9d1c5f830397` | 10 | 10 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/perf-issue.md` | `f5264c29516b` | 25 | 25 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/prototype.md` | `18bedc7e9249` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/refactoring.md` | `d4db06bb057f` | 16 | 16 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/runtime-forensics.md` | `8364ce4f1e7b` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/session-pickup.md` | `fcde2b226265` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/shipping.md` | `8f7e7b9ffbfc` | 12 | 12 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/trace-forensics.md` | `2aec6f16451c` | 14 | 14 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/visual-parity.md` | `248830ec74a5` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/poteto-mode/playbooks/worktree-cleanup.md` | `5ea9079b61ff` | 12 | 12 | ✅ 已同步 |
| `pstack/skills/poteto-mode/references/bugbot-triage.md` | `b2fc7d357127` | 142 | 120 | ✅ 已同步 |
| `pstack/skills/poteto-mode/worker.md` | `213fd63a4a03` | 11 | 11 | ✅ 已同步 |
| `pstack/skills/statechart/references/render.md` | `e7174ac7f686` | 229 | 229 | ✅ 已同步 |
| `pstack/skills/typescript-best-practices/references/patterns.md` | `f8dd99b63ecb` | 328 | 328 | ✅ 已同步 |

## 免翻譯清單（43 個自動化測試夾具檔）

以下為 `statechart/scripts/test/` 的自動化測試黃金輸出檔（golden test outputs），屬程式測試驗證比對用，不需翻譯：

- `pstack/skills/statechart/scripts/test/corpus/Counter/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterAction/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterDeadlock/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterFan/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterGuard/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterInitPast/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterInitPastHolds/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterInstance/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterJump/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterLoop/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterOrder/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterRules/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterStart/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterStop/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterTie/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterTieInGraph/report.md`
- `pstack/skills/statechart/scripts/test/corpus/CounterView/report.md`
- `pstack/skills/statechart/scripts/test/corpus/DieHard/report.md`
- `pstack/skills/statechart/scripts/test/corpus/FirstRule/report.md`
- `pstack/skills/statechart/scripts/test/corpus/HiddenClock/report.md`
- `pstack/skills/statechart/scripts/test/corpus/Login/report.md`
- `pstack/skills/statechart/scripts/test/corpus/LoginGuarded/report.md`
- `pstack/skills/statechart/scripts/test/corpus/LoginParallel/report.md`
- `pstack/skills/statechart/scripts/test/corpus/MediaPlayer/report.md`
- `pstack/skills/statechart/scripts/test/corpus/MediaPlayerFixed/report.md`
- `pstack/skills/statechart/scripts/test/corpus/MediaPlayerProps/report.md`
- `pstack/skills/statechart/scripts/test/corpus/PickWorker/report.md`
- `pstack/skills/statechart/scripts/test/corpus/Shadow/report.md`
- `pstack/skills/statechart/scripts/test/corpus/SpacedNames/report.md`
- `pstack/skills/statechart/scripts/test/corpus/TwoPhase/report.md`
- `pstack/skills/statechart/scripts/test/corpus/TwoPhaseFixed/report.md`
- `pstack/skills/statechart/scripts/test/corpus/TypeGuard/report.md`
- `pstack/skills/statechart/scripts/test/corpus/UserNoDeadlock/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/BranchFold/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/Clean/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/CustomAxiom/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/EquationArms/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/ErrorTactic/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/InlineSubproof/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/Mutual/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/NativeDecide/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/TermMode/report.md`
- `pstack/skills/statechart/scripts/test/lean-corpus/WithSorry/report.md`
