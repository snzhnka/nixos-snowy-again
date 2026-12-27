{ config, ... }:

let
  # Иконки Nerd Fonts (через JSON-коды, чтобы не съедались при копировании)
  iNix    = builtins.fromJSON ''"\uf313"'';       # 
  iKernel = builtins.fromJSON ''"\uebc6"'';       # 
  iUptime = builtins.fromJSON ''"\uf017"'';       # 
  iPkg    = builtins.fromJSON ''"\udb80\udfd7"''; #
  iShell  = builtins.fromJSON ''"\uf489"'';       # 
  iWm     = builtins.fromJSON ''"\uf2d0"'';       # 
  iTheme  = builtins.fromJSON ''"\udb80\udfe0"''; #
  iTerm   = builtins.fromJSON ''"\uea85"'';       # 
  iCpu    = builtins.fromJSON ''"\uf4bc"'';       # 
  iGpu    = builtins.fromJSON ''"\udb82\udcae"''; #
  iRam    = builtins.fromJSON ''"\uefc5"'';       # 
  iDisk   = builtins.fromJSON ''"\uf0a0"'';       # 
  iDot    = builtins.fromJSON ''"\uf444"'';       # 
in
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "kitty";
        source = "${config.home.homeDirectory}/.cache/fastfetch/nix-logo.png";
        width = 22;
        padding = {
          top = 2;
          left = 3;
          right = 5; # Отступ между снежинкой и текстом
        };
      };

      display = {
        separator = "  ";
        color = {
          keys = "blue";    # Подтягивает цвет primary из твоей палитры Kitty
          title = "blue";
        };
      };

      modules = [
        "break"
        {
          type = "title";
          format = "  {user-name-colored}@{host-name-colored}";
        }
        {
          type = "custom";
          format = "  ─────────────────────────────";
        }
        {
          type = "os";
          key = "  ${iNix} OS";
          format = "{name} {version}";
        }
        {
          type = "kernel";
          key = "  ${iKernel} Kernel";
          format = "{release}";
        }
        {
          type = "uptime";
          key = "  ${iUptime} Uptime";
        }
        {
          type = "packages";
          key = "  ${iPkg} Packages";
        }
        {
          type = "shell";
          key = "  ${iShell} Shell";
        }
        {
          type = "wm";
          key = "  ${iWm} WM";
        }
        {
          type = "theme";
          key = "  ${iTheme} Theme";
        }
        {
          type = "terminal";
          key = "  ${iTerm} Terminal";
        }
        {
          type = "custom";
          format = "  ─────────────────────────────";
        }
        {
          type = "cpu";
          key = "  ${iCpu} CPU";
          format = "{name} ({cores-logical})";
        }
        {
          type = "gpu";
          key = "  ${iGpu} GPU";
          format = "{name}";
        }
        {
          type = "memory";
          key = "  ${iRam} Memory";
        }
        {
          type = "disk";
          key = "  ${iDisk} Disk";
          folders = "/";
        }
        "break"
        {
          type = "colors";
          paddingLeft = 2;
          symbol = "circle";
        }
      ];
    };
  };
}
