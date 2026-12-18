{ pkgs, lib, ... }: {
  home.packages = with pkgs; [
    ripgrep
    tree-sitter
    gcc
    lua-language-server
    clang-tools
    pyright
    ruff
  ];

  programs.neovim = {
    enable         = true;
    viAlias        = true;
    defaultEditor  = true;
    waylandSupport = true;
    withPython3    = true;

    initLua = lib.mkMerge [
      ""
      "require(\"options\")"
      "require(\"keymaps\")"
      "require(\"autocmd\")"
      "require(\"usercmd\")"
      "require(\"ui\")"
      "require(\"lsp\")"
      ""
    ];
  };

  home.file.".config/nvim/lua/" = {
    enable = true;
    source = ./lua;
    recursive = true;
  };
}
