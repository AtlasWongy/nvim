return {
    cmd = { "dart", "language-server", "--protocol=lsp" },
    filetypes = { "dart" },
    root_markers = { "pubspec.yaml", "analysis_options.yaml", ".git" },

    init_options = {
        closingLabels = true,
        flutterOutline = true,
        onlyAnalyzeProjectsWithOpenFiles = true,
        suggestFromUnimportedLibraries = true,
    },

    settings = {
        dart = {
            completeFunctionCalls = true,
            showTodos = true,
            lineLength = 80,
            enableSdkFormatter = true,
            updateImportsOnRename = true,
        },
    },
}
