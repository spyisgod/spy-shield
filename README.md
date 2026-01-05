# 🛡️ spy-shield

Elite Security & Gunplay Realism Toolkit for FiveM. Prevent exploits and add hardcore realism to your server.

![Preview](./preview.png)

## ✨ Features
- **Anti-Godmode:** Active health monitoring to prevent infinite health exploits and external health freezes.
- **No-Recoil Prevention:** Combat external no-recoil scripts by forcing physical camera recoil and randomized weapon spread offsets.
- **Gunplay Realism:** Adds immersive camera shaking during firefights for a "Hardcore" feel.
- **Weapon Filtering:** Easily exclude specific weapons (e.g. tasers, fire extinguishers) from realism effects.
- **Performance Optimized:** Idle at 0.00ms, only activates 0.01ms - 0.05ms when armed and firing.

## 📦 Installation
1. Ensure you have [ox_lib](https://github.com/overextended/ox_lib) installed.
2. Copy `spy-shield` to your resources folder.
3. Add `ensure spy-shield` to your `server.cfg`.

## ⚙️ Configuration
Modify `config.lua` to adjust:
- `Config.AntiGodmode`: Toggle health monitoring and set max thresholds.
- `Config.Realism`: Fine-tune recoil strength, vertical/horizontal multipliers, and excluded weapons.

## 🛠 Weapon Hashing
The script uses hash maps for weapon identification. You can add any custom weapons by adding their hash to the `excludedWeapons` list.

---
Made with ❤️ by [spyisgod](https://github.com/spyisgod)
