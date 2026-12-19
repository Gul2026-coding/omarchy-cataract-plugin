# Global Cataract Backlog (Omarchy Plugin)

Native Omarchy/Quickshell panel plugin (`io.github.gul2026.cataract`) displaying global cataract surgical rates (CSR / million / year) and effective cataract surgical coverage (eCSC %).

## Files
- `manifest.json` — Plugin metadata and registration
- `Panel.qml` — Quickshell UI overlay

## Installation
Copy the plugin folder to your Omarchy plugins directory:
```bash
mkdir -p ~/.config/omarchy/plugins/io.github.gul2026.cataract
cp manifest.json Panel.qml ~/.config/omarchy/plugins/io.github.gul2026.cataract/
```

## Usage
Summon the panel from your terminal:
```bash
omarchy shell shell summon io.github.gul2026.cataract '{}'
```
