{ ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    settings = {
      window_padding_width = 16;
    };
    extraConfig = ''
      include colors.conf
    '';
  };
}
