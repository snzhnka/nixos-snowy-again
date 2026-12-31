{ pkgs, ... }:
{
  programs.lazyvim = {
    enable = true;

    # Включаем нужные LazyVim extras
    extras = {
      lang.nix.enable = true;

      lang.python = {
        enable = true;
        installDependencies = false;      # инструменты ставим через extraPackages
        installRuntimeDependencies = true; # python3 нужен для запуска
      };

      lang.rust = {
        enable = true;
        installDependencies = false;
        installRuntimeDependencies = false; # rust-analyzer и т.д. идут из extraPackages
      };

      lang.json.enable = true;
      lang.yaml.enable = true;
      lang.toml.enable = true;
    };

    # Все LSP, форматтеры и линтеры — из nixpkgs, без Mason
    extraPackages = with pkgs; [
      # Nix
      nixd
      alejandra

      # Python (ML)
      pyright
      ruff

      # Rust
      rust-analyzer
      rustfmt
      clippy

      # Shell
      bash-language-server
      shfmt
      shellcheck

      # CSS / HTML / JSON / YAML (LSP-серверы)
      vscode-langservers-extracted

      # Базовые утилиты
      lazygit
      ripgrep
      fd
    ];

    # Inline-кастомизация (оставляем как было)
    config = {
      options = ''
        vim.opt.relativenumber = false
        vim.opt.wrap = true
      '';
      keymaps = ''
        vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
      '';
    };
  };
}
