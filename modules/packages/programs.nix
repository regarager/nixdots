{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    anki
    concord-tui
    firefox
    ghostty
    gthumb
    jetbrains.idea
    kitty
    localsend
    signal-desktop
    sioyek
    vesktop
  ];
}
