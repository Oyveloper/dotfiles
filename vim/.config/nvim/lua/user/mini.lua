local has_mini_surround, mini_surround = pcall(require, 'mini.surround')
if has_mini_surround then
  mini_surround.setup()
end

if vim.g.vscode == nil then
  local has_mini_ai, mini_ai = pcall(require, 'mini.ai')
  if has_mini_ai then
    mini_ai.setup()
  end
  
  local has_mini_align, mini_align = pcall(require, 'mini.align')
  if has_mini_align then
    mini_align.setup()
  end
end
