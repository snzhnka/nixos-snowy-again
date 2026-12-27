{ ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    settings = {
      window_padding_width = 16; # отступ со всех сторон в пикселях (можно поставить 12, 16 или 20)
    };
    extraConfig = ''
      include colors.conf
    '';
  };
}
