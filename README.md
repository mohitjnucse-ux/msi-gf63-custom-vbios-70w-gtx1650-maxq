# MSI GF63 Thin 11SC — GTX 1650 Max-Q Custom VBIOS (70W Unlock)

A custom VBIOS flash for the GTX 1650 Max-Q on MSI GF63 Thin 11SC,
unlocking the power limit from 40W to 70W for significantly improved
GPU performance.

---

## ⚠️ Disclaimer

> Flashing your GPU VBIOS carries serious risks including permanent damage,
> warranty void, and system instability. The author is **not responsible**
> for any damage or data loss. **Proceed entirely at your own risk.**

---

## Results

| State | Temp | Power |
|---|---|---|
| 70W sustained (initial) | 78°C | 70W |
| After heat saturation | 88°C | ~60W |

Cooling system becomes the limiting factor at sustained load.
Tested with FurMark. See `docs/thermals.md` for full details.

---

## Prerequisites

- MSI GF63 Thin 11SC with GTX 1650 Max-Q (GDDR6)
- Windows 10/11
- NVFlash 5.590 patched → [Download from TechPowerUp](https://www.techpowerup.com/download/nvidia-nvflash-with-board-id-mismatch-disabled/)
  - Extract and Place inside the `scripts/` folder

---

---

## Usage

1. Right-click `scripts/flash.bat` → **Run as Administrator**
2. Accept the disclaimer
3. Choose an option:
   - `[1]` Flash Stock VBIOS — restores original 40W VBIOS
   - `[2]` Flash Custom VBIOS — applies 70W unlocked VBIOS
4. Type `YES` to confirm and let it complete
5. Reboot immediately after success

---

## Thermal Setup (Recommended)

For best results pair with:
- CPU Undervolt: -150mV via ThrottleStop, max power 20W
- Cooler Boost enabled
- Repasted CPU and GPU

---

## Screenshots

| FurMark 40W (Stock) | FurMark 70W (Custom) |
|---|---|
| ![40W](screenshots/FurMark_40watt.png) | ![70W](screenshots/FurMark_70watt.png) |

---

## Files

| File | Description |
|---|---|
| `vbios/custom/Custom_70watt_vbios.rom` | Modified 70W VBIOS |
| `vbios/stock/Stock_40watt_vbios.rom` | Original stock VBIOS backup |
| `scripts/flash.bat` | Interactive flash utility |
| `docs/thermals.md` | Thermal analysis and results |

---

## Tested On

- **Laptop:** MSI GF63 Thin 11SC
- **GPU:** NVIDIA GTX 1650 Max-Q (GDDR6)
- **Driver:** 560.xx
- **OS:** Windows 11