{ inputs, config, nixpkgs, ...}:

{
  programs.caelestia = {
    enable = true;
    systemd.enable = true;
    settings = { 
      bar.status.showBattery = true;
      paths.wallpaperDir = "~/Images"; 
    };
    cli.enable = true;
  };
}
