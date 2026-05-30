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

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Baghdad";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.mustafa = {
    isNormalUser = true;
    description = "Mustafa";
    extraGroups = [ "networkmanager" "wheel" "wireshark" ];
    initialPassword = "A8485ksk749";
    shell = pkgs.fish;
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  vim
  neovim
  code
  brave
  wget
  vscodium
  btop
  kitty
  fish
  oh-my-posh
  wireshark
  git
  gcc
  gnumake
  unzip
  ripgrep
  fd
  nodePackages.npm
  clang-tools
  python3
  python311Packages.python-lsp-server
  black
  pyright
  starship
  lsd 
  fzf
  prismlauncher
  zulu8
  zulu17
  zulu21
  clang-tools
  steam
  gparted
  lutris
  wineWowPackages.stable # لتشغيل ألعاب ويندوز
  winetricks
  motrix
#  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.  #  wget
  ];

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
    fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Open ports in the firewall.

  # تفعيل Steam كبرنامج مع ملحقاته الضرورية
  programs.steam = {
  enable = true;
  remotePlay.openFirewall = true; # اختياري: لفتح جدار الحماية للعب عن بعد
  dedicatedServer.openFirewall = true; # اختياري: للسيرفرات الخاصة
  };
  nixpkgs.config.allowUnfree = true;
  # تفعيل مكتبات 32-بت الضرورية للألعاب (مهم جداً)
  hardware.graphics.enable32Bit = true; 
  # ملاحظة: إذا كنت تستخدم نسخة NixOS أقدم من 24.05، استخدم hardware.opengl.driSupport32Bit = true; 
  
  boot.kernelParams = [ 
  "i915.enable_psr=0" 
  "i915.enable_fbc=0" 
  "i915.enable_dc=0" 
  ];

  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
  services.flatpak.enable = true;
  # 1. تفعيل برنامج Wireshark وتمكين الـ SUID wrapper
  programs.wireshark.enable = true;
  programs.wireshark.package = pkgs.wireshark;
  #

  nix.settings = {
  # إعطاء الأولوية للنسخ الجاهزة المحملة من الإنترنت
  substituters = [ "https://cache.nixos.org/" ];
  trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
  };

# إذا كنت مضطراً للبناء يدوياً، هذا الخيار يسرع العملية بتجاهل الاختبارات (أحياناً)
# لكن الأفضل هو الاعتماد على الـ Cache كما ذكرنا أعلاه
  programs.fish.enable = true;
# إذا كنت مضطراً للبناء يدوياً، هذا الخيار يسرع العملية بتجاهل الاختبارات (أحياناً)
# لكن الأفضل هو الاعتماد على الـ Cache كما ذكرنا أعلاه
  programs.starship.enable =true;
  ####
  programs.fish.interactiveShellInit = ''
  set -g fish_greeting ""

  # ألوان للمقترحات وتصحيح الأخطاء
  set -g fish_color_autosuggestion 555 brblack
  set -g fish_color_command cyan
  set -g fish_color_param blue
  set -g fish_color_error red

  # تفعيل Starship
  starship init fish | source
  '';
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
  programs.bash.interactiveShellInit = ''
  eval "$(oh-my-posh init bash --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/jandedobbeleer.omp.json')"
'';
}
