vim.pack.add {
  'https://github.com/civitasv/cmake-tools.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
}

require("cmake-tools").setup {}

local cmake_tools = require("cmake-tools")

local map = function(keys, func, desc)
    vim.keymap.set( 'n', keys, func, { desc = 'CMake: ' .. desc })
end

map("<leader>ma", cmake_tools.launch_args, "launch args")
map("<leader>mb", cmake_tools.build, "build")
map("<leader>mB", cmake_tools.build_current_file, "build current file")
map("<leader>mc", cmake_tools.clean, "clean" )
map("<leader>md", function() cmake_tools.debug({}) end, "debug" )
map("<leader>mD", cmake_tools.debug_current_file, "debug current file" )
map("<leader>mf", cmake_tools.show_target_files, "show model files or target" )
map("<leader>mg", cmake_tools.generate, "generate")
map("<leader>mi", cmake_tools.install, "install")
map("<leader>mn", cmake_tools.run, "run")
map("<leader>mN", cmake_tools.run_current_file, "run current file")
map("<leader>mo", cmake_tools.open_cache, "open CMakeCache")
map("<leader>mt", cmake_tools.run_test, "run test")

map("<leader>mep", cmake_tools.stop_executor, "executor stop")
map("<leader>mec", cmake_tools.close_executor, "executor close")
map("<leader>meo", cmake_tools.open_executor, "executor open")

map("<leader>mqb", cmake_tools.quick_build, "quick build")
map("<leader>mqd", function() cmake_tools.quick_debug({}) end, "quick debug")
map("<leader>mqr", cmake_tools.quick_run, "quick run")
map("<leader>mqs", function() require("cmake-tools.quickstart").quick_start() end, "quick start")

map("<leader>mrp", cmake_tools.stop_runner, "runner stop")
map("<leader>mrc", cmake_tools.close_runner, "runner close")
map("<leader>mro", cmake_tools.open_runner, "runner open")

map("<leader>msb", cmake_tools.select_build_preset, "select build preset")
map("<leader>msc", cmake_tools.select_configure_preset, "select configure preset")
map("<leader>msd", cmake_tools.select_build_dir, "select build dir")
map("<leader>msg", cmake_tools.select_build_target, "select build target")
map("<leader>msk", cmake_tools.select_kit, "select kit")
map("<leader>msl", cmake_tools.select_launch_target, "select launch target")
map("<leader>mst", cmake_tools.select_test_preset, "select test preset")
map("<leader>msw", cmake_tools.select_cwd, "select cwd")
map("<leader>msy", cmake_tools.select_build_type, "select build type")
