{...}: {
  xdg.configFile."wayshot/config.toml".text = ''
    [base]
    cursor = false
    freeze = true
    clipboard = false
    file = true
    stdout = false
    notifications = true

    [file]
    path = "$HOME/Pictures/Screenshots"
    name_format = "screenshot-%Y-%m-%d-%H-%M-%S"
    encoding = "png"
  '';
}
