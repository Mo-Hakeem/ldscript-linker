# LinkMap — GNU Linker Script

![LinkMap Preview](https://raw.githubusercontent.com/Mo-Hakeem/ldscript-linker/main/screenshots/preview.png)

Syntax highlighting, outline navigation, smart size hover, snippets, and an interactive **Read-Only / Editable Linker Script Analyzer** for **GNU LD** (`.ld`, `.lds`, `.ldscript`), **Keil Scatter** (`.sct`), and **IAR Linker Config** (`.icf`) files.

---

## Why LinkMap?

Reading or editing linker scripts by hand is error-prone. **LinkMap** gives you both a full-featured text editor experience and a one-click visual analyzer:

- **Safe by Default** — the visual Analyzer opens in **Read-Only** mode so accidental clicks never modify your linker script. Click **Enable Editing** when you want to edit regions, sections, or symbols visually (with native `Ctrl+S` save and `Ctrl+Z` undo/redo).
- **Memory Overlap Detection** — automatically flags overlapping `MEMORY` regions so Flash/RAM conflicts are caught immediately.

---

## Key Features

### Visual Linker Script Analyzer *(Click the graph icon in the editor title bar)*
- **Memory Regions** — cards showing attributes (`rx`, `rwx`, `rw`), `ORIGIN` (click to copy), and `LENGTH`.
- **Output Sections** — table of sections, flags (`NOLOAD`), `>` VMA region, `AT>` LMA region, input patterns, and defined symbols.
- **Top-Level Symbols & Assertions** — view/edit `ASSIGN` / `PROVIDE` symbols and `ASSERT(...)` checks.
- **Collapse / Expand All** — collapse individual blocks (`Memory Regions`, `Output Sections`, `Top-Level Symbols`, `Assertions`) or use **Expand All / Collapse All**.
- **Multi-Toolchain** — supports **GNU LD** (`.ld`, `.lds`, `.ldscript`), **Keil Scatter** (`.sct`), and **IAR Linker Config** (`.icf`).

### Text Editor Features
- **Rich Syntax Highlighting** — `MEMORY`, `SECTIONS`, `ENTRY`, `PROVIDE`, `ASSERT`, `KEEP`, `ALIGN`, `ORIGIN`/`LENGTH`, memory attributes, section names, location counter `.`, `> REGION` / `AT> REGION`, and `/* */` / `//` / `#` comments.
- **Outline & Breadcrumbs (`Ctrl+Shift+O`)** — jump directly to `ENTRY`, `MEMORY` regions, `SECTIONS` output sections, and symbols.
- **Smart Hover** — hover over any hex or `K`/`M`/`G` size literal (e.g. `0x0003E000` or `256K`) to see exact bytes and KiB/MiB, or hover over directives (`KEEP`, `AT`, `NOLOAD`, `PROVIDE`) for docs.
- **Snippets** — `entry`, `memory`, `sections`, `sec`, `data_at`, `bss`, `provide`, `assert`.

---

## EmbeddedMap Suite

Part of the **EmbeddedMap Pack** (`MohamedHakeem.embeddedmap-pack`):
- **HexMap** (`hexmap-viewer`) · **LinkMap** (`linkmap-ld`) · **MemMap** (`ldmap-syntax`) · **ElfMap** (`elfmap-viewer`) · **LinMap** (`ldf-syntax-analyzer`) · **CanMap** (`canmap-dbc`) · **StackMap** (`stackmap-su`) · **SvdMap** (`svdmap-svd`)

## License

MIT — see [LICENSE](LICENSE).
