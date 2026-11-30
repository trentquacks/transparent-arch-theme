# Preview
[![image](./preview/preview1.png)](https://github.com/trentquacks/transparent-arch-theme/blob/main/preview/preview1.png?raw=true)

# What
dotfiles that just makes everything transparent

# Installation
Requires `stow`. Back up any conflicting files (like `~/.bashrc`) first.

```bash
git clone https://github.com/trentquacks/transparent-arch-theme.git ~/dotfiles
mkdir -p ~/.config ~/.themes

stow --no-folding -d ~/dotfiles -t ~ home
stow --no-folding -d ~/dotfiles -t ~/.config .config
stow -d ~/dotfiles -t ~/.themes themes

# gtk4 theme + wallpaper timer
ln -sfn ~/.themes/Orianin-Dark-Compact-Transparent/gtk-4.0/{assets,gtk.css,gtk-dark.css} ~/.config/gtk-4.0/
systemctl --user enable --now wallpaper-changer.timer
```

# Packages

### wm
```bash
hyprland hypridle hyprlock hyprsunset hyprshot hyprpicker hyprshutdown hyprpolkitagent xdg-desktop-portal-hyprland
```

### shell
```bash
wayle-bin tofi awww clipse
```

### terminal
```bash
kitty neovim yazi chafa
```

### apps
```bash
nautilus vesktop
```

### theming
```bash
nwg-look bibata-cursor-theme-bin adwaita-fonts inter-font ttf-space-mono-nerd ttf-nerd-fonts-symbols
```

# Notes
- Includes a custom `systemd` user timer (`wallpaper-changer.timer`) for time-based day/night wallpapers (`~/Desktop/Wallpaper/{day,night}`).
- Custom transparent GTK theme is in `themes/Orianin-Dark-Compact-Transparent`.
