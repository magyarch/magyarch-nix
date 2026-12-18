{ config, pkgs, unstable, ... }:

{
  
  home.username = "xeoncpu";
  home.homeDirectory = "/home/xeoncpu";
  home.stateVersion = "26.05";
  programs.mpv = {
  enable = true;
  config = {
    hwdec = "vaapi";
    vo = "gpu";
    profile = "gpu-hq";
  };
};

  home.packages = with pkgs; [
        unstable.protontricks
        unstable.vkbasalt
        unstable.vlc  
   ];
  
}

