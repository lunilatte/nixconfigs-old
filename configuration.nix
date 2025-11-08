# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }: 

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages;

  networking.hostName = "KiberGulag"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  #fletpek for medved (no, us waydrod because suppoted)
  virtualisation.waydroid.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  #services.flatpak.enable = true;
  xdg.portal = { enable = true;
  extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
  # Set your time zone.
  time.timeZone = "Asia/Singapore";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_SG.UTF-8";
    LC_IDENTIFICATION = "en_SG.UTF-8";
    LC_MEASUREMENT = "en_SG.UTF-8";
    LC_MONETARY = "en_SG.UTF-8";
    LC_NAME = "en_SG.UTF-8";
    LC_NUMERIC = "en_SG.UTF-8";
    LC_PAPER = "en_SG.UTF-8";
    LC_TELEPHONE = "en_SG.UTF-8";
    LC_TIME = "en_SG.UTF-8";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.tsusat = {
    isNormalUser = true;
    description = "tsusat";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
    shell = pkgs.fish;
  };
  # fix polybar
  nixpkgs.overlays = [ (final: prev: 
  {
  polybar = prev.polybar.override {
   pulseSupport = true;
   i3Support = true;
  };
  })
  ];
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  #steam
  libreoffice-fresh
  neovim
  direnv
  btop
  kitty
  w3m
  copyq
  tmux
  i3
  feh
  fastfetch
  brightnessctl
  osu-lazer-bin
  rofi
  pulseaudio
  pavucontrol
  git
  #eww
  librewolf
  peaclock
  ranger
  fzf
  mpv
  yt-dlp
  #tlrc
  #lazygit
  picom
  polybar
  cage
  #xed-editor
  fm
  jamesdsp
  superTuxKart
  p7zip-rar
  wineWowPackages.staging
  transmission_4
  ntfs3g
  ungoogled-chromium
  vscodium
  freetube
  telegram-desktop
  #linuxKernel.packages.linux_zen.nvidia_x11_legacy470
  #tor-browser
  #ollama-cuda
  flatpak
  redshift
  android-file-transfer
  ncdu
  ];
  programs.fish.enable = true;
  #programs.steam = {
  #enable = true;
  #remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
  #dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
  #localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
#};

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
  # human error zone the second
  # save power so computer no di
  #services.tlp = {
  #    enable = true;
  #    settings = {
  #      CPU_SCALING_GOVERNOR_ON_AC = "performance";
  #      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

  #      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
  #      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

   #     CPU_MIN_PERF_ON_AC = 0;
   #     CPU_MAX_PERF_ON_AC = 100;
    #    CPU_MIN_PERF_ON_BAT = 0;
    #    CPU_MAX_PERF_ON_BAT = 20;

       #Optional helps save long term battery health
      # START_CHARGE_THRESH_BAT0 = 40; # 40 and below it starts to charge
      # STOP_CHARGE_THRESH_BAT0 = 80; # 80 and above it stops charging

      #};
#};
  # nix garbage trucker thingy
  nix.gc = {
   automatic = true;
   dates = "daily";
   options = "--delete-older-than 3d";
  };
  nix.settings.auto-optimise-store = true;
  # nvomitia is unusable because nvomitia is evil so no dont do driver
  hardware.graphics.enable = true;
  # nvomit again but for X11
  services.xserver.videoDrivers = ["nvidia"];
nixpkgs.config.nvidia.acceptLicense = true;
hardware.nvidia = {

    # Modesetting is required.
    modesetting.enable = true;

    # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
    # Enable this if you have graphical corruption issues or application crashes after waking
    # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead 
    # of just the bare essentials.
    powerManagement.enable = true;

    # Fine-grained power management. Turns off GPU when not in use.
    # Experimental and only works on modern Nvidia GPUs (Turing or newer).
    powerManagement.finegrained = true;

    # Use the NVidia open source kernel module (not to be confused with the
    # independent third-party "nouveau" open source driver).
    # Support is limited to the Turing and later architectures. Full list of 
    # supported GPUs is at: 
    # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus 
    # Only available from driver 515.43.04+
    open = false;

    # Enable the Nvidia settings menu,
	# accessible via `nvidia-settings`.
    nvidiaSettings = true;

    # Optionally, you may need to select the appropriate driver version for your specific GPU.
    package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
    prime = {
		offload = {
			enable = true;
			enableOffloadCmd = true;
		};
		# Make sure to use the correct Bus ID values for your system!
		intelBusId = "PCI:0:2:0";
		nvidiaBusId = "PCI:4:0:0";
                # amdgpuBusId = "PCI:54:0:0"; For AMD GPU
	};
};
  #aglio audio
    # rtkit is optional but recommended
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    jack.enable = true;
  };
 # swep and memri
   swapDevices = [
    { device = "/swapfile"; size = 4096; }  # 4GB swapfile, adjust according to your needs
  ];
    boot.kernelParams = [
    "zswap.enabled=1"                # Enable zswap
    "zswap.compression_algorithm=lz4" # Set compression algorithm (lz4 is fast and commonly used)
    "zswap.max_pool_percent=20"       # Limit the pool size to 20% of RAM (can adjust this based on your system)
    "swapaccount=1"                   # Enable swap accounting (optional, but useful for monitoring swap usage)
	"noatime"
	"nodiratime"
	"commit=60"
  # Tell kernel to use cgroups_v2 exclusively
  "cgroup_no_v1=all"
  "systemd.unified_cgroup_hierarchy=yes"
  ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 1; # when swapping to ssd, otherwise change to 1
    "vm.vfs_cache_pressure" = 50;
    "vm.dirty_background_ratio" = 20;
    "vm.dirty_ratio" = 50;
    # these are the zen-kernel tweaks to CFS defaults (mostly)
    "kernel.sched_latency_ns" = 4000000;
    # should be one-eighth of sched_latency (this ratio is not
    # configurable, apparently -- so while zen changes that to
    # one-tenth, we cannot):
    "kernel.sched_min_granularity_ns" = 500000;
    "kernel.sched_wakeup_granularity_ns" = 50000;
    "kernel.sched_migration_cost_ns" = 250000;
    "kernel.sched_cfs_bandwidth_slice_us" = 3000;
    "kernel.sched_nr_migrate" = 128;
  };
  # Let users put things in appropriately-weighted scopes
  systemd = {
    extraConfig = ''
      DefaultCPUAccounting=yes
      DefaultMemoryAccounting=yes
      DefaultIOAccounting=yes
    '';
    user.extraConfig = ''
      DefaultCPUAccounting=yes
      DefaultMemoryAccounting=yes
      DefaultIOAccounting=yes
    '';
    services."user@".serviceConfig.Delegate = true;
  };
  systemd.services.nix-daemon.serviceConfig = {
    CPUWeight = 20;
    IOWeight = 20;
  };
# font
 fonts.packages = with pkgs; [
  noto-fonts-cjk-sans
  noto-fonts
  noto-fonts-emoji
  nerd-fonts.droid-sans-mono
];
# xerneas
services.xserver = {
	xkb = {
		layout = "us";
		variant="";
	};
	enable = true;
	displayManager = {
#		lightdm.enable = false;
		startx.enable = true;
	};
	windowManager.i3.enable = true;
	desktopManager = {
		xterm.enable = false;
	};
};
# patch

  # Enable the Budgie Desktop Environment.
  #services.xserver.displayManager.lightdm.enable = true;
  
  #services.xserver.desktopManager.budgie.enable = true;

environment.pathsToLink = ["/libexec"]; # for i3
environment.variables = {

};
# imtell
hardware.cpu.intel.updateMicrocode = true;
# no di
services.thermald.enable = true;
# pem
security.pam.loginLimits = [
  { domain = "@users"; item = "rtprio"; type = "-"; value = 99; }
];
# chinse
i18n.inputMethod = {
   type = "fcitx5";
   enable = true;
   fcitx5.addons = with pkgs; [
     fcitx5-mozc
     fcitx5-chinese-addons
     fcitx5-gtk
   ];
 };
}
