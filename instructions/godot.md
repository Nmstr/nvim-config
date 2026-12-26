# Expose godot lsp

1. Open Godot
2. Go to `Editor > Editor Settings > Network > Language Server`
3. Set `Remote Host` to `127.0.0.1`
4. Set `Remote Port` to `6005`

# Allow opening files in nvim from godot

1. Open Godot
2. Go to `Editor > Editor Settings > Text Editor > External`
3. Check `Use External Editor`
4. Set `Exec Path` to `nvim`
5. Set `Exec Flags` to `--server {project}/.godot/nvim.sock --remote-send "<C-\><C-N>:e {file}<CR>:call cursor({line}+1,{col})<CR>"`
6. Make sure `Auto Reload Scripts on External Change` is checked under `Editor > Editor Settings > Text Editor > Behaviour`

> [!NOTE]
> Nvim needs to be launched with `nvim --listen .godot/nvim.sock` from your project root

# Create alias (recommended)
1. Open `~/.zshrc`
2. Add `alias gnvim="nvim --listen .godot/nvim.sock"`

# Enable Debug Adapter

1. Open Godot
2. Go to `Editor > Editor Settings > Network > Debug Adapter`
3. Set `Remote Port` to `6006`

