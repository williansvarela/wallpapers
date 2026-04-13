# Wallpapers Collection

A curated collection of wallpapers from different sources.

## 🚀 Quick Setup

Install wallpapers and scripts using GNU Stow:

```bash
# Clone the repository
git clone <repository-url> ~/wallpapers
cd ~/wallpapers

# Install wallpapers and scripts
./run.sh
```

This will:
- Symlink `images/` to `~/Imagens/wallpaper/`
- Symlink scripts to your system PATH

## 📜 Scripts

### Random Wallpaper Rotation (`random-wallpaper-cosmic.sh`)

Automatically sets random wallpapers for dual monitor setups in Cosmic desktop:
- **DP-1**: Random landscape wallpaper
- **DP-2**: Random portrait wallpaper

```bash
# Run once to change wallpapers
random-wallpaper-cosmic.sh

# Set up automatic rotation (add to crontab)
# Change wallpaper every 30 minutes
*/30 * * * * /path/to/random-wallpaper-cosmic.sh
```


## 🖥️ Desktop Environment Support

### Cosmic Desktop (System76)

The `random-wallpaper-cosmic.sh` script is specifically designed for Cosmic desktop environment and supports:
- Dual monitor configurations
- Different wallpapers per monitor
- Portrait/landscape orientation handling
- Automatic configuration file updates

## 🔧 Customization

### Adding New Wallpapers

1. **Landscape wallpapers**: Add to `images/` directory
2. **Portrait wallpapers**: Add to `images/portrait/` directory

### Modifying Scripts

Scripts are located in `scripts/` directory and can be customized:
- Modify Cosmic config paths for different monitor setups
- Adjust file extension patterns as needed

### Monitor Configuration

For different monitor setups, edit `random-wallpaper-cosmic.sh`:

```bash
# Default configuration
SCREEN_DP1="$CONFIG_DIR/output.DP-1"    # Primary landscape monitor
SCREEN_DP2="$CONFIG_DIR/output.DP-2"    # Secondary portrait monitor

# Update these paths to match your monitor names
# Find your monitor names in ~/.config/cosmic/com.system76.CosmicBackground/v1/
```

## 📋 Requirements

- **GNU Stow**: For symlink management
- **Linux system**: Scripts tested on modern Linux distributions
- **Cosmic Desktop**: For automated wallpaper rotation (optional)
- **Standard utilities**: `find`, `shuf`, `sed` (usually pre-installed)

### Installation of Requirements

```bash
# Ubuntu/Debian
sudo apt install stow

# Fedora
sudo dnf install stow

# Arch Linux
sudo pacman -S stow
```

## 🚦 Usage Examples

### One-time wallpaper change
```bash
random-wallpaper-cosmic.sh
```

### Automated rotation (crontab)
```bash
# Edit crontab
crontab -e

# Add line for wallpaper change every hour
0 * * * * /home/user/.local/bin/random-wallpaper-cosmic.sh

# Or every 15 minutes
*/15 * * * * /home/user/.local/bin/random-wallpaper-cosmic.sh
```

## 📄 License

This collection is for personal use. Individual wallpapers may have their own licensing terms.
