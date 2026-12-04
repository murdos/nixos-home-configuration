{ pkgs, ... }:
with pkgs;
{
  imports =
    let
      ls = dir: builtins.map (f: (dir + "/${f}")) (builtins.attrNames (builtins.readDir dir));
    in
    ls ./apps/desktop;
  home.packages = [
    chromium
    slack
    discord
    element-desktop
    signal-desktop
    picard
    chromaprint
    sound-juicer
    opencloud-desktop
    keepassxc
    proton-vpn
    pdftk # for manipulating pdfs
    xournalpp # for annotating pdfs
    handbrake # for converting videos
    inkscape
    koodo-reader # for reading ebooks
    obsidian
    bitwarden-desktop
    pinta # for quick image editing
    vlc
  ];
  programs.foliate.enable = true;
  xsession.numlock.enable = true;
}
