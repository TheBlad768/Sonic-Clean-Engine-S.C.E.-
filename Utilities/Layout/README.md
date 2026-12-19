# Universal 64x64 Layout Converter

Converts uncompressed Sonic 1 (256x256), Sonic 2 (128x128), Sonic 3 & Knuckles (128x128), and SCE (128x128) chunk and layout files into split 64x64 chunks and separate `foreground` / `background` layout files.

---

## Arguments

| Flag | Required | Default | Description |
| :--- | :--- | :--- | :--- |
| `--format` | No | `sce` | Source game format: `sce`, `s3k`, `s2`, or `s1`. |
| `--primary` | No | `None` | Shared base chunk file for the entire zone (used in `sce` and `s3k`). Always starts at chunk ID `0`. |
| `--chunks` | **Yes** | — | Act-specific (secondary) chunk file(s), or standalone zone chunk file(s). |
| `--layouts` | For `sce`/`s3k`/`s2` | `[]` | Combined FG+BG layout file(s). Must match the number of `--chunks` files (unless using 1 shared chunk file for multiple layouts). |
| `--fg-layouts` | For `s1` | `[]` | Foreground layout file(s) for Sonic 1. Must match the number of `--chunks` files. |
| `--bg-layouts` | No (For `s1`) | `[]` | Background layout file(s) for Sonic 1 (optional). |
| `--keep-loop` | No | `False` | Preserves Sonic 1 loop flag (`0x80` -> `0x8000`) in the output 64x64 layout. |
| `--max-height` | No | `400` | Sets `MaxSize.Height` row pointer table size in the output layout header. |

---

## Usage Examples by Format

### 1. SCE (`--format sce`)
* **Single Act (with Primary + Secondary chunks):**
  ```bat
  layout_convert.py --format sce --primary "Primary.unc" --chunks "Act 1 Secondary.unc" --layouts "1.unc"
  ```
* **Multiple Acts (sharing one Primary chunk file):**
  ```bat
  layout_convert.py --format sce --primary "Primary.unc" --chunks "Act 1 Secondary.unc" "Act 2 Secondary.unc" --layouts "1.unc" "2.unc"
  ```
* **Single Chunk File (no Primary/Secondary split):**
  ```bat
  layout_convert.py --format sce --chunks "Chunks.unc" --layouts "1.unc" "2.unc"
  ```

### 2. Sonic 3 & Knuckles (`--format s3k`)
* **Multiple Acts (with Primary + Secondary chunks):**
  ```bat
  layout_convert.py --format s3k --primary "AIZ Primary.unc" --chunks "AIZ 1 Secondary.unc" "AIZ 2 Secondary.unc" --layouts "AIZ1.unc" "AIZ2.unc"
  ```
* **Single Act (standalone chunk file):**
  ```bat
  layout_convert.py --format s3k --chunks "DDZ.unc" --layouts "DDZ.unc"
  ```

### 3. Sonic 2 (`--format s2`)
* **Whole Zone (1 shared chunk file + 2 act layouts):**
  ```bat
  layout_convert.py --format s2 --chunks "EHZ.unc" --layouts "EHZ1.unc" "EHZ2.unc"
  ```
* **Single Act:**
  ```bat
  layout_convert.py --format s2 --chunks "EHZ.unc" --layouts "EHZ1.unc"
  ```

### 4. Sonic 1 (`--format s1`)
* **Single Act (with FG and BG layouts + loop flags):**
  ```bat
  layout_convert.py --format s1 --chunks "GHZ.unc" --fg-layouts "GHZ1.unc" --bg-layouts "GHZ_BG.unc" --keep-loop
  ```
* **Multiple Acts:**
  ```bat
  layout_convert.py --format s1 --chunks "GHZ.unc" "GHZ.unc" --fg-layouts "GHZ1.unc" "GHZ2.unc" --bg-layouts "GHZ_BG.unc" "GHZ_BG.unc" --keep-loop
  ```

---

## Output Files
For every input file `<name>.unc`, the script generates:
* **Chunks:** `<name>_64.unc`
* **Foreground Layout:** `<name>_FG_64.unc`
* **Background Layout:** `<name>_BG_64.unc`
