{ ... }:

let
  # Коды иконок Nerd Fonts v3 (не съедаются при копировании)
  iClock = builtins.fromJSON ''"\uf017"''; #    (таймер)
  iFolder = builtins.fromJSON ''"\udb80\ude4b"''; #    (папка)
  iBranch = builtins.fromJSON ''"\udb81\ude2c"''; #    (ветка git)
  iSprout = builtins.fromJSON ''"\udb81\udf25"''; #    (росток перед git)
  iMusic  = builtins.fromJSON ''"\udb80\udf88"''; #    (музыка)
  iGithub = builtins.fromJSON ''"\udb80\udea4"''; #    (GitHub)
in
{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;

    settings = builtins.fromTOML ''
      add_newline = false

      format = """
      $cmd_duration ''${env_var.SNOW}$directory$git_branch
        $character"""

      [env_var.SNOW]
      variable = "SNOW"
      format = '[](bold fg:153)[ $user](bold bg:153 fg:235)[](bold fg:153) '
      disabled = false

      [fill]
      symbol = '-'
      style = 'fg:245'

      [character]
      success_symbol = "[ ](bold fg:243)"
      error_symbol = "[ ](bold fg:244)"

      [package]
      disabled = true

      [git_branch]
      style = "bg: 252"
      symbol = "${iBranch}"
      truncation_length = 12
      truncation_symbol = ""
      format = " ${iSprout} [](bold fg:252)[$symbol $branch(:$remote_branch)](fg:235 bg:252)[ ](bold fg:252)"

      [git_commit]
      commit_hash_length = 4
      tag_symbol = " "

      [git_state]
      format = '[\($state( $progress_current of $progress_total)\)]($style) '
      cherry_pick = "[🍒 PICKING](bold red)"

      [git_status]
      conflicted = " 🏳 "
      ahead = " 🏎💨 "
      behind = " 😰 "
      diverged = " 😵 "
      untracked = " 🤷 ‍"
      stashed = " 📦 "
      modified = " 📝 "
      staged = '[++\($count\)](green)'
      renamed = " ✍️ "
      deleted = " 🗑 "

      [hostname]
      ssh_only = false
      format = "[•$hostname](bg:252 bold fg:235)[](bold fg:252)"
      trim_at = ".companyname.com"
      disabled = false

      [line_break]
      disabled = false

      [memory_usage]
      disabled = true
      threshold = -1
      symbol = " "
      style = "bold dimmed green"

      [time]
      disabled = true
      format = '🕙[\[ $time \]]($style) '
      time_format = "%T"

      [username]
      style_user = "bold bg:252 fg:235"
      style_root = "red bold"
      format = "[](bold fg:252)[$user]($style)"
      disabled = false
      show_always = true

      [directory]
      home_symbol = ""
      read_only = "  "
      style = "bg:255 fg:240"
      truncation_length = 2
      truncation_symbol = ".../"
      format = '[](bold fg:255)[${iFolder} → $path]($style)[](bold fg:255)'

      [directory.substitutions]
      "Desktop" = "  "
      "Documents" = "  "
      "Downloads" = "  "
      "Music" = " ${iMusic} "
      "Pictures" = "  "
      "Videos" = "  "
      "GitHub" = " ${iGithub} "
      "nixos" = "  "

      [cmd_duration]
      min_time = 0
      format = '[](bold fg:252)[${iClock} $duration](bold bg:252 fg:235)[](bold fg:252)'
    '';
  };
}
