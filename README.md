# Checkbox Toggle – A Minimal Neovim Plugin

[![Made for Neovim](https://img.shields.io/badge/Neovim-%2357A143.svg?style=flat&logo=neovim&logoColor=white)](#)
![Language](https://img.shields.io/badge/Lua-2C2D72?style=flat&logo=lua&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue.svg)
![Status](https://img.shields.io/badge/Status-Active-success)

A lightweight Neovim plugin for toggling Markdown-style checkbox states directly in the editor. Perfect for task lists, project notes, and keeping track of todos without leaving Neovim.

---

## ✨ Features

- Cycles checkboxes through:
  - `[ ]` → unchecked  
  - `[x]` → completed  
  - `[-]` → in progress
- Works even if a different glyph is inside the brackets
- Includes a dedicated function to mark a line as pending immediately
- Zero dependencies — pure Lua

---

## 📦 Installation

You can install directly from GitHub:

### Lazy.nvim

```lua
{
    'adnair2024/mm',
    dependencies = {
        'MeanderingProgrammer/render-markdown.nvim',
    },
    config = function()
        local mm = require('mm')
        
        -- Initialize render-markdown (optional: it usually auto-sets up)
        require('render-markdown').setup({})
        
        -- Default Toggle: Todo -> In Progress -> Done
        vim.keymap.set('n', '<leader>mt', mm.toggle_checkbox, { desc = "Toggle Markdown Checkbox State" })
        
        -- Optional: Jump straight to Pending/In Progress
        vim.keymap.set('n', '<leader>mp', mm.set_pending, { desc = "Set Checkbox to Pending [-]" })
    end
}
```

### Packer.nvim

```lua
use "adnair2024/mm"
```

---

## ⚙️ Setup & Keymaps

Since the plugin file is `lua/mm.lua`, require it like:

```lua
local checkbox = require("mm")
```

Then set keymaps in your config:

```lua
vim.keymap.set("n", "<leader>tt", checkbox.toggle_checkbox, { desc = "Toggle checkbox state" })
vim.keymap.set("n", "<leader>tp", checkbox.set_pending,      { desc = "Mark task as pending" })
```

---

## 🧠 How It Works

- `toggle_checkbox()` updates the checkbox on the current line in a loop:

  ```
  [ ] → [x] → [-] → [ ] → ...
  ```

- `set_pending()` forces the current line to:

  ```
  [-]
  ```

Works in Markdown, plaintext, or any file type where you keep checklists.

---

## 📝 License

MIT — use freely, modify openly, enjoy coding.
