# LinkMap (`linkmap-ld`) — Code & Feature Review (`v0.3.0`)

A technical review of **LinkMap — GNU Linker Script** (`ld_syntax_ext` v0.3.0) covering **code/UX findings** and **recommended new features**.

---

## 1. Findings (Bugs, Edge Cases & Improvements)

### 1.1 `.sct` and `.icf` lack language registration, syntax highlighting, outline, and hover
- **Where:** `package.json` (lines 40–41, 57, 62–77); `src/extension.ts` (line 196)
- **What happens:** The Custom Editor and `editor/title` button work for `.sct` and `.icf`, but `contributes.languages` only registers `.ld`, `.lds`, `.ldscript`. Because `LdSymbolProvider` and `LdHoverProvider` target `{ language: 'ld' }`, Keil Scatter and IAR `.icf` files get no syntax highlighting, outline, or hover in the text editor.
- **Fix:** Register language definitions/grammars (or language IDs) for `.sct` and `.icf` and bind outline/hover providers to them.

### 1.2 GNU LD section header & `SECTIONS` statement parsing gaps
- **Where:** `src/parser.ts` (lines 231–266); `src/extension.ts` (line 116)
- **What happens:**
  - `secM` requires `:` immediately after section name/flags, so sections with explicit VMA or `AT(...)` / `ALIGN(...)` before `:` (e.g., `.text 0x08000000 :`, `.data : AT(__etext)`) fail to match or miss `AT(...)`.
  - Inside `SECTIONS`, statements like `startup.o(.isr_vector)`, `EXCLUDE_FILE(...)`, `FILL(...)`, `LONG(...)`, `BYTE(...)`, and `QUAD(...)` are silently dropped.
  - Multi-line `} > VMA AT> LMA`, `REGION_ALIAS`, `PHDRS`, `OVERLAY`, and `INCLUDE` directives are not tracked.
- **Fix:** Broaden the section header grammar and track `AT(...)`, `REGION_ALIAS`, and `INCLUDE`.

### 1.3 Arithmetic `MEMORY` expressions bypass overlap detection
- **Where:** `src/parser.ts` (`evalSizeLiteral`, lines 38–51); `src/webview.ts` (lines 163–175)
- **What happens:** Expressions like `ORIGIN = 0x08000000 + 16K` or `LENGTH = 512K - 16K` evaluate to `undefined` and are silently filtered out of overlap detection in `src/webview.ts:164`.
- **Fix:** Add a small recursive-descent arithmetic evaluator (`+`, `-`, `*`, `/`, `K`/`M`/`G`, and defined symbol constants).

### 1.4 IAR `.icf` & Keil `.sct` regex fragility
- **Where:** `src/parser.ts` (`parseIarIcf`, lines 140–150; `parseLinkerScript`, line 167)
- **What happens:**
  - `parseIarIcf` requires `\n}` at column 0, failing on single-line blocks (`place in ROM_region { readonly };`) or indented closing braces.
  - Keil scatter detection requires `LR_\w+\s+0x...`, so scatter files whose load region does not start with `LR_` fall through to GNU LD.
- **Fix:** Use brace-depth scanning for `.icf` blocks and detect scatter syntax by `{\s*...\s*}` load/exec region structure.

### 1.5 Unused edit-mode code & thin test coverage
- **Where:** `src/extension.ts` (lines 168–177); `src/parser.ts` (`serializeLinkerScript`, lines 280–334); `src/webview.ts` (lines 142–146, 294–320, 344–368); `test/parser.test.js`
- **What happens:** `editable = false` leaves ~150 lines of edit UI and `serializeLinkerScript` dead (`{ type: 'applyData' }` is unhandled), `LdHoverProvider` does not skip comments, and `test/parser.test.js` only checks array counts.

---

## 2. Recommended New Features

1. **Live Diagnostics (`vscode.DiagnosticCollection`)**: Flag `MEMORY` overlaps, undefined `> REGION` / `AT> REGION` targets, missing `KEEP()` on `.isr_vector`, `.bss`/`.noinit` missing `(NOLOAD)`, and unresolved `INCLUDE` files in the Problems panel.
2. **Go-to-Definition & Reference Navigation**: Ctrl+Click from `> FLASH`, `AT> FLASH`, `ORIGIN(RAM)`, `LENGTH(RAM)`, `ADDR(.data)`, `LOADADDR(.data)`, or `INCLUDE "mem.ld"` to its definition.
3. **Expression Evaluator & Visual Memory Address Map**: Scaled address-space bar showing bootloader/app/calibration/EEPROM/RAM regions, free gaps, and overlaps even when computed with arithmetic expressions.
4. **C / Startup Boundary Symbol Cross-Check**: Detect `_sidata`, `_sdata`, `_edata`, `_sbss`, `_ebss`, `_estack` and export/verify matching C `extern uint32_t` declarations and MPU/DMA alignment.
5. **GNU LD Formatter & C Preprocessor Support**: `DocumentFormattingEditProvider` plus optional `#define` / `#include` resolution for `.ld.S` scripts.
6. **Companion `.map` Utilization Overlay**: Show actual used bytes from a matching `.map` file directly inside each `MEMORY` region in LinkMap.

---

## 3. Suggested Priority Order

| Priority | Item | Effort | Impact |
| :--- | :--- | :--- | :--- |
| **P0** | Support `AT(...)`, VMA before `:`, arithmetic `MEMORY` expressions | Small–Medium | Fixes real-world `.ld` parsing & overlap checks |
| **P0** | Fix `.icf` brace parsing & `.sct` detection + language support | Small | Full Keil/IAR editor support |
| **P1** | Live `DiagnosticCollection` (overlaps, missing `KEEP`, bad regions) | Medium | Catches linker bugs before build |
| **P1** | Expand `test/parser.test.js` + remove/wire dead edit code | Small | Clean codebase & regression safety |
| **P2** | Go-to-Definition + Visual scaled Memory Map | Medium | Faster navigation & partitioning |
| **P3** | `.ld.S` preprocessor support + `.map` usage overlay | Medium–Large | End-to-end linker workflow |
