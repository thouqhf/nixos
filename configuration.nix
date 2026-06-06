{ config, lib, pkgs, ... }:

let
  home-manager = builtins.fetchTarball "https://github.com/nix-community/home-manager/archive/release-26.05.tar.gz";
in

{
  imports =
    [ 
      ./hardware-configuration.nix
      (import "${home-manager}/nixos")
    ];

  boot.loader = {
    grub = {
      device = "nodev";
      enable = true;
      efiSupport = true;
      useOSProber = true;
    };
    efi.canTouchEfiVariables = true;
  };

  hardware = {
    bluetooth.enable = true;
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      open = false;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      modesetting.enable = true;
      prime = {
        sync.enable = true;
        intelBusId = "PCI:0:2:0";
        nvidiaBusId = "PCI:1:0:0";
      };
    };
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  time.timeZone = "Europe/Moscow";

  documentation.enable = false;

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  users = {
    users.thought = {
      isNormalUser = true;
      extraGroups = [ "wheel" "lp" "networkmanager" "audio" "vboxusers" ];
    };
    defaultUserShell = pkgs.zsh;
  };

  virtualisation.virtualbox.host.enable = true;

  services = {
    xserver.videoDrivers = ["nvidia"];
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
    };
    blueman.enable = true;
    dbus.enable = true;
    libinput.enable = true;
    openssh.enable = true;
    printing = {
      enable = true;
      drivers = with pkgs; [ hplip ];
    };
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };

  programs = {
    nano.enable = false;
    zsh.enable = true;
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    throne = {
      enable = true;
      tunMode.enable = true;
    };
    gamemode.enable = true;
    steam.enable = true;
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ 
    git gcc binutils nasm btop fastfetch musikcube tmux oniux
    jetbrains.clion
    librewolf brave
    discord easyeffects
    prismlauncher openjdk
    libreoffice-fresh krita obs-studio
    kitty waybar wofi dunst hyprpaper hyprshot brightnessctl thunar gnome-calculator wayscriber adwaita-icon-theme
    hyprpolkitagent wl-clipboard wl-clip-persist
  ];

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-hyprland xdg-desktop-portal-gtk ];
  };
  
  fonts = {
    enableDefaultPackages = false;
    packages = with pkgs; [ jetbrains-mono font-awesome noto-fonts noto-fonts-cjk-sans noto-fonts-cjk-serif ];
  };

  home-manager.users.thought = { config, pkgs, ... }: {
    gtk = {
      enable = true;
      theme = {
        name = "Graphite-Dark";
        package = pkgs.graphite-gtk-theme;
      };
    };
    programs.vim = {
      enable = true;
      plugins = with pkgs.vimPlugins; [ syntastic nerdtree ];
      extraConfig = builtins.readFile ./dotfiles/.vimrc;
    };
    home.file = {
      ".zshrc".source = ./dotfiles/.zshrc;
    };
    xdg.configFile = {
      "hypr".source = ./dotfiles/.config/hypr;
      "kitty".source = ./dotfiles/.config/kitty;
      "waybar".source = ./dotfiles/.config/waybar;
      "wofi".source = ./dotfiles/.config/wofi;
      "dunst".source = ./dotfiles/.config/dunst;
      "tmux".source = ./dotfiles/.config/tmux;
    };
    home.stateVersion = "26.05";
  };

  system.stateVersion = "26.05";

}
