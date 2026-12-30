return {
  cmd = {'clangd'},
  filetypes = {'c','cpp'},
  root_markers = {
        'compile_commands.json',
        'compile_flags.txt',
        'CMakeLists.txt',
        'Makefile',
        '.git',
  },
}
