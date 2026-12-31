{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.mango.hmModules.mango
    inputs.lazyvim.homeManagerModules.default
    ./lazyvim.nix
    ./mango.nix
    ./quickshell.nix
    ./matugen.nix
    ./rofi.nix
    ./starship.nix
    ./kitty.nix
    ./fastfetch.nix
  ];

  home.username = "snowflake";
  home.homeDirectory = "/home/snowflake";
  home.stateVersion = "26.11";
  #dconf.enable = true;

  programs.home-manager.enable = true;
  programs.mpv.enable = true;
  #programs.lazyvim.enable = true;
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      function fish_greeting
        set -l c_accent (set_color blue)
        set -l c_dim (set_color brblack)
        set -l c_text (set_color normal)

        set -l up_sec (cut -d. -f1 /proc/uptime)
        set -l up_h (math "floor($up_sec / 3600)")
        set -l up_m (math "floor(($up_sec % 3600) / 60)")

        set -l mem_info (free -h | awk '/^Mem:/ {print $3 "/" $2}')
        set -l disk_info (df -h / | awk 'NR==2 {print $5}')
        set -l now_time (date "+%H:%M · %d %b")

        printf " %s|%s %s $USER%s %s(%s)%s  ·  %s%s %sч %sм  ·  %s%s %s  ·  %s%s %s\n\n" \
          "$c_accent" "$c_text" "$c_accent" "$c_text" "$c_dim" "$now_time" "$c_text" \
          "$c_accent" "$c_text" "$up_h" "$up_m" \
          "$c_accent" "$c_text" "$mem_info" \
          "$c_accent" "$c_text" "$disk_info"
      end
    '';
  };





  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-pipewire-audio-capture
    ];
  };

  home.packages = with pkgs; [
    # matugen and wallpapers
    matugen
    awww
    jq
    loupe
    #Images and shi
    gimp
    imagemagick
    papers
    # music
    kew
    #programming
    python3
    # tty, launchers and files
    kitty
    rofi
    nautilus
    file-roller
    unzip
    # games
    osu-lazer-bin

    # screenshots and clipboard
    grim
    slurp
    wl-clipboard
    cliphist
    wtype

    # fonts
    nerd-fonts.jetbrains-mono
    inter
    noto-fonts-color-emoji

    # media and system control
    brightnessctl
    playerctl
  ];

  services.kdeconnect = {
    enable = true;
    indicator = true;
    };
  systemd.user.services.cliphist = {
    Unit.Description = "Clipboard history (cliphist)";
    Service = {
      ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste -t text --watch ${pkgs.cliphist}/bin/cliphist store";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "default.target" ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "org.kde.dolphin.desktop" ];
    };
  };
    xdg.userDirs = {
    enable = true;
    createDirectories = true;
    #!!!LOCALIZE IT!!!
    desktop = "${config.home.homeDirectory}/Рабочий стол";
    documents = "${config.home.homeDirectory}/Документы";
    download = "${config.home.homeDirectory}/Загрузки";
    music = "${config.home.homeDirectory}/Музыка";
    pictures = "${config.home.homeDirectory}/Изображения";
    publicShare = "${config.home.homeDirectory}/Общедоступные";
    templates = "${config.home.homeDirectory}/Шаблоны";
    videos = "${config.home.homeDirectory}/Видео";
  };
}
