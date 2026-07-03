# Plasma Color Scheme Toggler

KDE Plasma 6 panel widget to toggle between two color schemes manually or automatically by time of day.

<img width="724" height="567" alt="image" src="https://github.com/user-attachments/assets/91991d1d-2cb9-4bf5-a381-ecb8d7051ad2" />

## Features

- One-click toggle between BreezeLight and BreezeDark
- Automatic day/night switching with configurable times (hour + minute precision)
- Green indicator dot when auto-switch is enabled
- Tooltip shows current scheme and next switch time

## Installation

### Option 1 — Plasma 6 (recommended)

Clone the repo and run the install script:

```bash
git clone https://github.com/craudio/plasma-color-scheme-toggler.git
cd plasma-color-scheme-toggler
./install.sh
```

Then right-click the panel → Add Widgets → search for "Color Scheme Toggler".

### Option 2 — Manual copy

```bash
git clone https://github.com/craudio/plasma-color-scheme-toggler.git
cp -r plasma-color-scheme-toggler ~/.local/share/plasma/plasmoids/com.github.opencode.colorschemetoggler-v4
plasmashell --replace &
```

### Option 3 — kpackagetool6

```bash
git clone https://github.com/craudio/plasma-color-scheme-toggler.git
cd plasma-color-scheme-toggler
kpackagetool6 -t Plasma/Applet -i .
```

## Configuration

Right-click the widget → Configure "Color Scheme Toggler" to set:

- Enable/disable auto-switch
- Day start time (hour + minute)
- Night start time (hour + minute)

The color schemes default to BreezeLight and BreezeDark. To change them, edit the config file directly:

```bash
kwriteconfig5 --file ~/.config/plasma-org.kde.plasma.desktop-appletsrc \
  --group "Containments" --group "1" --group "Applets" --group "com.github.opencode.colorschemetoggler-v4" \
  --group "Configuration" --group "General" \
  --key "colorSchemeA" "YourScheme"
```

## License

GPL-3

## Author

Cláudio Brandão — [craudio@disroot.org](mailto:craudio@disroot.org)
