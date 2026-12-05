# nvim_note-mkdocs

A terminal-first Markdown note-taking workflow powered by **Neovim** and **MkDocs Material**. Paste screenshots directly from your system clipboard into Markdown files with a single shortcut and preview the rendered notes in real time on `localhost`.

## Features

- **One-Key Image Pasting:** Press `<Space>p` in Normal mode to save clipboard images into a local `assets/` folder relative to the current note and insert the Markdown link automatically (via `img-clip.nvim`).
- **Live Browser Preview:** Instant hot-reload in the browser whenever you save (`:w`) a file in Neovim.
- **Clean Dark UI:** Preconfigured MkDocs Material theme (`slate` palette) with syntax highlighting, code copy buttons, and built-in search.

## Project Structure

```text
.
├── docs/               # Markdown notes and local assets/ directories
├── nvim-config/        # Neovim configuration (lazy.nvim + img-clip.nvim)
├── mkdocs.yml          # MkDocs Material configuration
└── requirements.txt    # Python dependencies
```

## Prerequisites

- **Neovim** (v0.9+)
- **Python 3** (`python3-venv`)
- **Clipboard utility (Linux):** `wl-clipboard` (Wayland) or `xclip` (X11)

## Quick Start

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/megaknight777/nvim_note-mkdocs.git](https://github.com/megaknight777/nvim_note-mkdocs.git)
   cd nvim_note-mkdocs
   ```

2. **Set up the Python environment and start the local server:**
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   mkdocs serve -a 127.0.0.1:8000
   ```
   Open `http://127.0.0.1:8000` in your browser.

3. **Apply the Neovim configuration (optional):**
   Copy the files from `nvim-config/` to `~/.config/nvim/` to replicate the exact keybindings and plugin setup:
   ```bash
   cp -r nvim-config/* ~/.config/nvim/
   ```

## Usage

1. Open or create a Markdown file inside `docs/` (e.g., `nvim docs/index.md`).
2. Take a screenshot or copy an image to your system clipboard.
3. Press `<Space>p` in Neovim Normal mode to embed the image.
4. Save the file (`:w`) — the page at `http://127.0.0.1:8000` refreshes automatically.
