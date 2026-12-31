{ config, pkgs, ... }:

{
  # Включаем KVM для процессоров AMD
  boot.kernelModules = [ "kvm-amd" ];

  # Включаем Podman с поддержкой доступа к устройствам (GPU/KVM)
  virtualisation.podman = {
    enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };
  virtualisation.libvirtd.enable = true;

  # Включаем аппаратное ускорение графики AMD (OpenGL / Vulkan для эмулятора)
  hardware.graphics.enable = true;

  environment.systemPackages = with pkgs; [
    distrobox
  ];

  programs.xwayland.enable = true;

  # Права пользователя на KVM и GPU
  users.users.snowflake.extraGroups = [ "kvm" "libvirtd" "video" "render" ];
}

