{ config, pkgs, ... }:

{
  # ── GTK / Adwaita ──
  # 1. В блоке gtk оставляем импорт colors.css (Home Manager создаст gtk.css -> /nix/store/...)
  gtk = {
    enable = true;
    colorScheme = "dark";
    theme = { name = "adw-gtk3-dark"; package = pkgs.adw-gtk3; };
    iconTheme = { name = "WhiteSur-dark"; package = pkgs.whitesur-icon-theme; };
    cursorTheme = { name = "GoogleDot-Black"; package = pkgs.google-cursor; size = 24; };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk3.extraCss = ''@import url("${config.home.homeDirectory}/.config/gtk-3.0/colors.css");'';
    gtk4.extraCss = ''@import url("${config.home.homeDirectory}/.config/gtk-4.0/colors.css");'';
  };


dconf.settings."org/gnome/desktop/interface" = {
  color-scheme = "prefer-dark";
  # Убираем gtk-theme = "adw-gtk3-dark", чтобы libadwaita не ломала стили
 # icon-theme = "WhiteSur-dark";
  #cursor-theme = "GoogleDot-Black";
  font-name = "Inter 11";
  document-font-name = "Inter 11";
  monospace-font-name = "JetBrainsMono Nerd Font 10";

};

  # ── Qt / KDE ──
  # qt6ct красит Qt6; для Qt5-приложений запускай с QT_QPA_PLATFORMTHEME=qt5ct
  # (или поменяй значение ниже на "qt5ct", если у тебя в основном Qt5).
  home.sessionVariables.QT_QPA_PLATFORMTHEME = "qt6ct";

  home.packages = with pkgs; [
    adw-gtk3
    papirus-icon-theme
    bibata-cursors
    qt6Packages.qt6ct
    libsForQt5.qt5ct
    whitesur-icon-theme
    google-cursor
  ];

  xdg.configFile = {
    "matugen/config.toml".text = ''
      [config]
      backend = "matugen"
      palette = "vibrant"

      [templates.mango]
      input_path = '~/.config/matugen/templates/mango-colors.conf'
      output_path = '~/.config/mango/colors.conf'
      post_hook = 'mmsg dispatch reload_config'

      [templates.quickshell]
      input_path = '~/.config/matugen/templates/quickshell-colors.json'
      output_path = '~/.cache/quickshell/theme.json'

      [templates.fastfetch]
      input_path = '~/.config/matugen/templates/fastfetch-hook.sh'
      output_path = '~/.cache/matugen/fastfetch-hook.sh'
      post_hook = 'bash ~/.cache/matugen/fastfetch-hook.sh'

      [templates.rofi]
      input_path = '~/.config/matugen/templates/rofi-colors.rasi'
      output_path = '~/.config/rofi/colors.rasi'

      [templates.gtk3]
      input_path = '~/.config/matugen/templates/gtk-colors.css'
      output_path = '~/.config/gtk-3.0/colors.css'

      [templates.gtk4]
      input_path = '~/.config/matugen/templates/gtk4-colors.css'
      output_path = '~/.config/gtk-4.0/colors.css'
      post_hook = 'nautilus -q || true'

      [templates.kitty]
      input_path = '~/.config/matugen/templates/kitty-colors.conf'
      output_path = '~/.config/kitty/colors.conf'
      post_hook = 'pkill -USR1 kitty || true'
      [templates.kdeglobals]
      input_path = '~/.config/matugen/templates/kdeglobals'
      output_path = '~/.config/kdeglobals'
    '';

    "matugen/templates/mango-colors.conf".text = ''
      # Сгенерировано Matugen
      border_color = "0x{{colors.primary.default.hex_stripped}}ff"
      focus_color = "0x{{colors.secondary.default.hex_stripped}}ff"
      urgent_color = "0x{{colors.error.default.hex_stripped}}ff"
    '';

    "matugen/templates/quickshell-colors.json".text = ''
      {
        "primary": "{{colors.primary.default.hex}}",
        "onPrimary": "{{colors.on_primary.default.hex}}",
        "surface": "{{colors.surface.default.hex}}",
        "onSurface": "{{colors.on_surface.default.hex}}",
        "secondary": "{{colors.secondary.default.hex}}",
        "background": "{{colors.background.default.hex}}",
        "error": "{{colors.error.default.hex}}"
      }
    '';
    "matugen/templates/fastfetch-hook.sh".text = ''
      #!/usr/bin/env bash
      mkdir -p ~/.cache/fastfetch
      magick -background none /run/current-system/sw/share/icons/hicolor/scalable/apps/nix-snowflake.svg \
        -fill "{{colors.primary.default.hex}}" -colorize 100% \
        ~/.cache/fastfetch/nix-logo.png
    '';

    "matugen/templates/rofi-colors.rasi".text = ''
      * {
          red:                         {{colors.error.default.hex}};
          blue:                        {{colors.secondary.default.hex}};
          lightfg:                     {{colors.primary.default.hex}};
          lightbg:                     {{colors.surface_variant.default.hex}};
          background:                  {{colors.background.default.hex}};
          foreground:                  {{colors.on_background.default.hex}};
          selected-normal-foreground:  {{colors.on_primary.default.hex}};
          selected-active-foreground:  {{colors.on_secondary.default.hex}};
          selected-urgent-foreground:  {{colors.on_error.default.hex}};
          separatorcolor:              var(foreground);
          urgent-foreground:           var(red);
          alternate-urgent-background: var(lightbg);
          background-color:            transparent;
          border-color:                var(foreground);
          normal-background:           var(background);
          selected-urgent-background:  var(red);
          alternate-active-background: var(lightbg);
          spacing:                     2;
          alternate-normal-foreground: var(foreground);
          urgent-background:           var(background);
          active-foreground:           var(blue);
          selected-active-background:  var(blue);
          active-background:           var(background);
          selected-normal-background:  var(lightfg);
          alternate-normal-background: var(lightbg);
          normal-foreground:           var(foreground);
          alternate-urgent-foreground: var(red);
          alternate-active-foreground: var(blue);
      }
    '';

    # libadwaita (GTK4) + GTK3 named colors

    # 3. В шаблон gtk-colors.css добавляем :root для нового Nautilus (libadwaita)
        # Шаблон для GTK3 (только @define-color)
    # Шаблон для GTK3 (стиль macOS Pitch Black)
    "matugen/templates/gtk-colors.css".text = ''
      @define-color accent_color {{colors.primary.default.hex}};
      @define-color accent_bg_color {{colors.primary.default.hex}};
      @define-color accent_fg_color {{colors.on_primary.default.hex}};
      @define-color window_bg_color #000000;
      @define-color window_fg_color #f5f5f7;
      @define-color view_bg_color #000000;
      @define-color view_fg_color #f5f5f7;
      @define-color headerbar_bg_color #0a0a0a;
      @define-color headerbar_fg_color #f5f5f7;
      @define-color headerbar_border_color rgba(255, 255, 255, 0.08);
      @define-color sidebar_bg_color #0d0d0f;
      @define-color sidebar_fg_color #e5e5ea;
      @define-color card_bg_color #141416;
      @define-color card_fg_color #f5f5f7;
      @define-color dialog_bg_color #121214;
      @define-color dialog_fg_color #f5f5f7;
      @define-color popover_bg_color #18181b;
      @define-color popover_fg_color #f5f5f7;
      @define-color shade_color rgba(0, 0, 0, 0.7);
      @define-color scrollbar_outline_color rgba(255, 255, 255, 0.15);

      @define-color theme_bg_color @window_bg_color;
      @define-color theme_fg_color @window_fg_color;
      @define-color theme_base_color @view_bg_color;
      @define-color theme_text_color @view_fg_color;
      @define-color theme_selected_bg_color @accent_bg_color;
      @define-color theme_selected_fg_color @accent_fg_color;
      @define-color insensitive_bg_color #050505;
      @define-color insensitive_fg_color #6e6e73;
      @define-color borders_color @headerbar_border_color;
      @define-color theme_unfocused_bg_color #000000;
      @define-color theme_unfocused_fg_color #f5f5f7;
    '';


    # Шаблон для современного libadwaita / GTK 4.16+ (только :root)
        # Шаблон для GTK4 / libadwaita (стиль macOS Pitch Black)
    "matugen/templates/gtk4-colors.css".text = ''
      :root {
        /* Акцентные цвета из обоев (в духе macOS Accent Color) */
        --accent-color: {{colors.primary.default.hex}};
        --accent-bg-color: {{colors.primary.default.hex}};
        --accent-fg-color: {{colors.on_primary.default.hex}};

        /* Чисто чёрный основной фон (#000000) */
        --window-bg-color: #000000;
        --window-fg-color: #f5f5f7;
        --view-bg-color: #000000;
        --view-fg-color: #f5f5f7;

        /* Верхняя панель и боковое меню (графитовый оттенок Apple) */
        --headerbar-bg-color: #0a0a0a;
        --headerbar-fg-color: #f5f5f7;
        --headerbar-border-color: rgba(255, 255, 255, 0.08);
        --headerbar-backdrop-color: #000000;

        --sidebar-bg-color: #0d0d0f;
        --sidebar-fg-color: #e5e5ea;
        --sidebar-backdrop-color: #08080a;
        --sidebar-border-color: rgba(255, 255, 255, 0.08);

        /* Карточки, диалоги и всплывающие меню */
        --card-bg-color: #141416;
        --card-fg-color: #f5f5f7;
        --dialog-bg-color: #121214;
        --dialog-fg-color: #f5f5f7;
        --popover-bg-color: #18181b;
        --popover-fg-color: #f5f5f7;
      }

      /* Лёгкая стилизация под macOS (скругления и тонкие рамки) */
      window, .background {
        background-color: #000000;
      }

      popover > contents {
        border-radius: 12px;
        border: 1px solid rgba(255, 255, 255, 0.12);
        box-shadow: 0 12px 32px rgba(0, 0, 0, 0.85);
      }

      button {
        border-radius: 8px;
      }
    '';


    # KColorScheme для KDE/Qt (читается и kdeglobals-приложениями, и qtct)
    "matugen/templates/kdeglobals".text = ''
      [General]
      ColorScheme=Matugen
      Name=Matugen
      widgetStyle=Fusion

      [Icons]
      Theme=WhiteSur-dark


      [KDE]
      SingleClick=false

      [Colors:Window]
      BackgroundNormal={{colors.surface.default.hex}}
      BackgroundAlternate={{colors.surface_variant.default.hex}}
      ForegroundNormal={{colors.on_surface.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundLink={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundNeutral={{colors.secondary.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:View]
      BackgroundNormal={{colors.surface.default.hex}}
      BackgroundAlternate={{colors.surface_variant.default.hex}}
      ForegroundNormal={{colors.on_surface.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundLink={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundNeutral={{colors.secondary.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:Button]
      BackgroundNormal={{colors.surface_variant.default.hex}}
      BackgroundAlternate={{colors.surface.default.hex}}
      ForegroundNormal={{colors.on_surface.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundNeutral={{colors.secondary.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:Selection]
      BackgroundNormal={{colors.primary.default.hex}}
      BackgroundAlternate={{colors.primary.default.hex}}
      ForegroundNormal={{colors.on_primary.default.hex}}
      ForegroundInactive={{colors.on_primary.default.hex}}
      ForegroundActive={{colors.on_primary.default.hex}}
      ForegroundLink={{colors.on_primary.default.hex}}
      ForegroundNegative={{colors.on_error.default.hex}}
      ForegroundPositive={{colors.on_secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:Tooltip]
      BackgroundNormal={{colors.surface_variant.default.hex}}
      ForegroundNormal={{colors.on_surface_variant.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:Complementary]
      BackgroundNormal={{colors.surface_variant.default.hex}}
      BackgroundAlternate={{colors.surface.default.hex}}
      ForegroundNormal={{colors.on_surface_variant.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}

      [Colors:Header]
      BackgroundNormal={{colors.surface.default.hex}}
      BackgroundAlternate={{colors.surface_variant.default.hex}}
      ForegroundNormal={{colors.on_surface.default.hex}}
      ForegroundInactive={{colors.on_surface_variant.default.hex}}
      ForegroundActive={{colors.primary.default.hex}}
      ForegroundNegative={{colors.error.default.hex}}
      ForegroundPositive={{colors.secondary.default.hex}}
      DecorationFocus={{colors.primary.default.hex}}
      DecorationHover={{colors.primary.default.hex}}
    '';

    # qt6ct / qt5ct используют тот же kdeglobals как палитру
    "qt6ct/qt6ct.conf".text = ''
      [Appearance]
      color_scheme_path=${config.home.homeDirectory}/.config/kdeglobals
      custom_palette=true
      style=Fusion
      icon_theme=WhiteSur-dark
      standard_dialogs=default

      [Fonts]
      general=Inter,11,-1,5,50,0,0,0,0,0
      fixed=JetBrainsMono Nerd Font,10,-1,5,50,0,0,0,0,0
    '';

    "qt5ct/qt5ct.conf".text = ''
      [Appearance]
      color_scheme_path=${config.home.homeDirectory}/.config/kdeglobals
      custom_palette=true
      style=Fusion
      icon_theme=WhiteSur-dark
      standard_dialogs=default

      [Fonts]
      general=Inter,11,-1,5,50,0,0,0,0,0
      fixed=JetBrainsMono Nerd Font,10,-1,5,50,0,0,0,0,0
    '';
    "matugen/templates/kitty-colors.conf".text = ''
      background            {{colors.background.default.hex}}
      foreground            {{colors.on_surface.default.hex}}
      cursor                {{colors.on_surface.default.hex}}
      selection_background  {{colors.secondary_container.default.hex}}
      selection_foreground  {{colors.on_secondary_container.default.hex}}

      color0                {{colors.surface_container_lowest.default.hex}}
      color1                {{colors.error.default.hex}}
      color2                {{colors.tertiary.default.hex}}
      color3                {{colors.secondary.default.hex}}
      color4                {{colors.primary.default.hex}}
      color5                {{colors.tertiary_container.default.hex}}
      color6                {{colors.secondary_container.default.hex}}
      color7                {{colors.on_surface.default.hex}}
      color8                {{colors.outline.default.hex}}
      color9                {{colors.error.default.hex}}
      color10               {{colors.tertiary.default.hex}}
      color11               {{colors.secondary.default.hex}}
      color12               {{colors.primary.default.hex}}
      color13               {{colors.tertiary_container.default.hex}}
      color14               {{colors.secondary_container.default.hex}}
      color15               {{colors.on_surface_variant.default.hex}}

      color255              {{colors.primary.default.hex}}
      color254              {{colors.primary_container.default.hex}}
      color253              {{colors.secondary.default.hex}}
      color252              {{colors.secondary_container.default.hex}}
      color251              {{colors.tertiary.default.hex}}
      color250              {{colors.tertiary_container.default.hex}}
      color249              {{colors.error.default.hex}}
      color248              {{colors.error_container.default.hex}}

      color232              {{colors.on_primary.default.hex}}
      color233              {{colors.on_primary_container.default.hex}}
      color234              {{colors.on_secondary.default.hex}}
      color235              {{colors.on_secondary_container.default.hex}}
      color236              {{colors.on_tertiary.default.hex}}
      color237              {{colors.on_tertiary_container.default.hex}}
      color238              {{colors.on_error.default.hex}}
      color239              {{colors.on_error_container.default.hex}}
      color240              {{colors.on_primary.default.hex}}

      color243              {{colors.primary.default.hex}}
      color244              {{colors.error.default.hex}}
      color245              {{colors.outline_variant.default.hex}}
    '';
  };
}
