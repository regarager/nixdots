{...}: {
  programs.tmux = {
    enable = true;

    extraConfig = ''
      bind-key h select-pane -L
      bind-key j select-pane -D
      bind-key k select-pane -U
      unbind-key l
      bind-key l select-pane -R

      # vim keys for scrolling: prefix + [ then j/k, C-u/C-d, C-b/C-f, g/G
      set -g mode-keys vi
      bind-key -T copy-mode-vi v send-keys -X begin-selection
      bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
    '';
  };
}
