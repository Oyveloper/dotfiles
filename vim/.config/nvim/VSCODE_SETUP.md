# VSCode-Neovim Optimized Setup

This configuration is optimized for performance with vscode-neovim. The key changes made:

## Configuration Changes

### What was removed/disabled in VSCode mode:
- **Mini plugins** (surround, ai, align) - VSCode handles these natively
- **vim-easymotion** - Use VSCode's jump commands instead
- **vim-commentary** - VSCode has built-in commenting
- **switch.vim** - Not needed in VSCode
- **All UI plugins** - VSCode provides the UI
- **All LSP/completion plugins** - VSCode handles this

### What's enabled in VSCode mode:
- Core Neovim editing (motions, visual mode, etc.)
- Custom keymaps that call VSCode commands
- Clipboard integration
- Fast timeoutlen (300ms instead of 500ms)

## Recommended VSCode Settings

Add these to your VSCode `settings.json`:

```json
{
  "vscode-neovim.neovimInitVimPaths.darwin": "~/.config/nvim/init.lua",
  
  "vscode-neovim.useCtrlKeysForInsertMode": true,
  "vscode-neovim.useCtrlKeysForNormalMode": true,
  
  "vscode-neovim.compositeKeys": {
    "jk": {
      "command": "vscode-neovim.escape"
    }
  },
  
  "editor.lineNumbers": "relative",
  "editor.cursorSurroundingLines": 8,
  
  "extensions.experimental.affinity": {
    "asvetliakov.vscode-neovim": 1
  }
}
```

## Key Bindings Reference

### File Navigation
- `<leader>ff` - Quick Open
- `<leader>ft` - Find in Files
- `<leader>fb` - Show All Editors
- `<leader>fs` - Go to Symbol
- `<leader>fc` - Show Commands

### Code Navigation
- `gd` - Go to Definition (built-in)
- `gs` - Open Definition to the Side
- `gr` - Find References (built-in)
- `gn` - Next Diagnostic
- `gp` - Previous Diagnostic

### Refactoring
- `<leader>r` - Show Refactor Menu
- `<leader>rn` - Rename Symbol
- `<leader>ca` - Code Actions

### Window Management
- `<C-h/j/k/l>` - Navigate between splits
- `<leader>w` - Window command prefix
- `<leader>wL` - Move Editor to Next Group
- `<leader>wH` - Move Editor to Previous Group
- `<leader>wJ` - Move Editor Below
- `<leader>wK` - Move Editor Above

### Folding
- `zc` - Fold
- `zo` - Unfold
- `za` - Toggle Fold
- `zM` - Fold All
- `zR` - Unfold All

### Git
- `<leader>gg` - Open LazyGit (requires lazygit extension)
- `<leader>gr` - Revert Selected Ranges

### Other
- `<leader>e` - Show Active File in Explorer
- `<leader>bk` - Close Editor
- `<leader>wo` - Close Other Editors

## Performance Tips

1. **Restart VSCode** after updating your Neovim config
2. **Use VSCode's native features** instead of Neovim plugins when in VSCode
3. **Keep timeoutlen low** (300ms) for faster key response
4. **Disable unused keybindings** in VSCode that conflict with Neovim
5. **Check the output panel** for vscode-neovim errors if you experience sync issues

## Troubleshooting

### If you experience lag or sync issues:

1. Check VSCode Output panel (View > Output > vscode-neovim)
2. Make sure no heavy plugins are loading in VSCode mode
3. Restart the Neovim instance: `Cmd+Shift+P` > "Neovim: Restart"
4. Clear lazy.nvim cache if needed: `rm -rf ~/.local/share/nvim/lazy`

### Common issues:

- **Out of sync** - Usually caused by plugins that modify text (surround, autopairs, etc.)
- **Slow response** - Check if heavy plugins are loading (use `:Lazy` in regular nvim)
- **Keybindings not working** - Check for conflicts in VSCode keybindings

## Testing Your Config

To verify everything is working correctly:

1. Open VSCode
2. Open a file
3. Enter normal mode and try: `<leader>ff` (should open Quick Open)
4. Try `gd` on a symbol (should go to definition)
5. Try `<leader>r` (should show refactor menu)

If any of these don't work, check the vscode-neovim output panel for errors.


