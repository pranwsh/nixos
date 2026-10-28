-- langs/java.lua
local java_home = os.getenv("JAVA_HOME") -- set by `nix develop` / direnv

return {
  lsp = {
    servers = {
      -- Binary comes from `jdt-language-server` (nixpkgs has no `jdtls` attr).
      jdtls = {
        -- Plain Java has no pom.xml/gradlew, so also root on flake.nix/.git.
        -- (Neovim 0.11+ vim.lsp.config style.)
        root_markers = { "flake.nix", ".git", "pom.xml", "build.gradle", "gradlew" },

        settings = {
          java = {
            configuration = {
              updateBuildConfiguration = "automatic",
              runtimes = java_home and {
                { name = "JavaSE-25", path = java_home, default = true },
              } or nil,
            },
            errors = {
              -- "error" is noisy without a build file; downgrade it
              incompleteClasspath = "warning",
            },
          },
        },
      },
    },
  },

  lint = {
    linters_by_ft = {
      java = { "checkstyle" },
    },
  },
}
