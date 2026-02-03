# Project Structure Copier

<div align="center">

![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![No Dependencies](https://img.shields.io/badge/Zero%20Dependencies-success?style=for-the-badge)

**Instantly copy your project structure to clipboard context.**  
**Optimized for LLMs (ChatGPT, Claude, etc.)**

</div>

---

## Features

- **Zero Dependencies** - Just one click install. No Python/Node/etc required on Windows.
- **Context Menu** - Right-click any folder to copy.
- **Terminal Command** - Use `structure` directly in VS Code / CMD.
- **LLM Ready** - Formats file contents for AI context ingestion.

---

## Installation (Windows)

1. **Download** or Clone this repository.
2. Right-click **`install_context_menu.bat`** and select **Run as Administrator**.
3. **Restart your Terminal/IDE** (to use the command line).

> **Uninstall:** Run `uninstall.bat` to remove everything cleanly.

---

## Usage

### Option 1: Right-Click
1. Right-click any folder (or inside a folder).
2. Choose:
   - **Copy Project Structure**: Just the tree.
   - **Copy Structure + Content**: Tree + Full Code of all files.

### Option 2: Terminal
Once installed, open any terminal (CMD, PowerShell, VS Code) in your project:

```powershell
# Copy structure only
structure

# Copy structure + all file contents
structure --content

# Copy a specific folder
structure "src/components" --content
```

### Option 3: Linux / macOS
```bash
chmod +x structure_tool.sh
./structure_tool.sh            # Structure only
./structure_tool.sh --content  # With content
```

---

## Example Output

**Command:** `structure --content`

**Clipboard Result:**
```text
Project/
+--- src/
|   +--- app.py
|   \--- utils.py
\--- README.md

====================
File Contents:
====================

--- START OF FILE: app.py ---
print("Hello World")
--- END OF FILE: app.py ---
```

---

<div align="center">
Made for Developers & AI
</div>
