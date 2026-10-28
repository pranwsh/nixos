{
  pkgs,
  lib,
  ...
}:

let
  langPackages = {
    python = with pkgs; [ pyright ruff ];
    nix = with pkgs; [ nixd nixfmt statix ];
    lua = with pkgs; [ lua-language-server selene ];
    go = with pkgs; [ gopls golangci-lint ];
    cpp = with pkgs; [ clang-tools cppcheck ];
    haskell = with pkgs; [ haskell-language-server hlint ];
    rust = with pkgs; [ rust-analyzer clippy rustfmt cargo rustc ];
    java = with pkgs; [ jdt-language-server checkstyle ];
  };
  allExtraPackages = lib.flatten (lib.attrValues langPackages);
in
{
  home.file.".config/nvim" = {
    source = ./nvim;
    recursive = true;
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    withRuby = false;
    withPython3 = false;
    plugins = with pkgs.vimPlugins; [
      nvim-lspconfig
      nvim-jdtls
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      cmp-cmdline
      luasnip
      cmp_luasnip
      friendly-snippets
      gitsigns-nvim
      (nvim-treesitter.withPlugins (p: [
        p.lua p.nix p.c p.cpp p.go p.commonlisp p.python p.java p.rust p.haskell
      ]))
      nvim-lint
      rustaceanvim
      catppuccin-nvim
      which-key-nvim
      indent-blankline-nvim
      colorizer
      mini-nvim
      vimtex
      telescope-nvim
      plenary-nvim
      opencode-nvim
    ];
    extraPackages = allExtraPackages;
  };
}
