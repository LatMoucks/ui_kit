return {
  dev_log = {
    enabled = false,
  },
  fvm = true,
  debugger = {
    enabled = true,
    exception_breakpoints = {},
    run_via_dap = true,
    register_configurations = function(paths)
      -- For some reason dap uses the dart cmd instead of the flutter one
      -- in certain repos. This is here to basically override that.
      local dap = require 'dap'
      dap.configurations.flutter = {
        {
          name = "Launch Flutter App",
          type = "flutter",
          request = "launch",
          flutterSdkPath = "/Users/mloucks/fvm/default/bin/flutter",
          dartSdkPath = "/Users/mloucks/fvm/default/bin/dart",
          program = "${workspaceFolder}/lib/main.dart",
          cwd = "${workspaceFolder}",
          exceptionBreakpoints = {},
          exception_breakpoints = {},
          stopOnEntry = false,
          toolArgs = { "run" },
        },
      }
      dap.configurations.dart = {
        {
          name = "Launch Flutter App",
          type = "flutter",
          request = "launch",
          flutterSdkPath = "/Users/mloucks/fvm/default/bin/flutter",
          dartSdkPath = "/Users/mloucks/fvm/default/bin/dart",
          program = "${workspaceFolder}/lib/main.dart",
          cwd = "${workspaceFolder}",
          exceptionBreakpoints = {},
          exception_breakpoints = {},
          stopOnEntry = false,
          toolArgs = { "run" },
        },
      }
      dap.adapters.flutter = {
        exceptionBreakpoints = {},
        exception_breakpoints = {},

        stopOnEntry = false,
        type = "executable",
        command = "flutter",
        args = { "debug_adapter" },
        options = {
          detached = false,
        },
      }
      dap.adapters.dart = {
        exceptionBreakpoints = {},
        exception_breakpoints = {},
        stopOnEntry = false,
        type = "executable",
        command = "flutter",
        args = { "debug_adapter" },
        options = {
          detached = false,
        },
      }
    end,
  },
}
