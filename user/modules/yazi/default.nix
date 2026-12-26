{
  programs.yazi.enable = true;

  home.file.".config/yazi/" = {
    enable = true;
    source = ./yazi;
    recursive = true;
  };
}
