# MSI GF63 Custom VBIOS (70W TDP) GTX 1650 Max-Q

## Overview

This repository documents testing and benchmarking of a custom higher-power GTX 1650 Max-Q VBIOS on the MSI GF63 Thin 11SC.

### Test System

* Laptop: MSI GF63 Thin 11SC
* CPU: Intel Core i5-11400H
* GPU: NVIDIA GTX 1650 Max-Q
* Cooler Boost Enabled
* CPU Undervolt: -150mV Core / -150mV Cache

---

## Warning

⚠️ Flashing a VBIOS carries a risk of hardware failure, instability, and warranty loss.

Proceed only if:

* You understand the risks.
* You have a backup of your original VBIOS.
* Your system is compatible.

---

## Repository Structure

```text
Repository
│
├── scripts/
│   └── flash.bat
│
├── vbios/
│   ├── stock/
│   │   └── stock.rom
│   │
│   └── custom/
│       └── 70_watt_vbios.rom
│
├── screenshots/
│
└── README.md
```

---

## Required Downloads

### NVFlash

Download NVFlash from:

https://www.techpowerup.com/download/nvidia-nvflash-with-board-id-mismatch-disabled/

After downloading:

1. Extract the archive.
2. Copy:

```text
nvflash64_patched_5.590.0.exe
```

into:

```text
scripts/
```

Final structure:

```text
scripts/
├── flash.bat
└── nvflash64_patched_5.590.0.exe
```


## Usage

1. Download or clone the repository.
2. Download NVFlash.
3. Place the required files in their folders.
4. Run:

```text
scripts/flash.bat
```

as Administrator.

---

## Benchmark Results

| Metric          | Stock VBIOS | Custom VBIOS |
| --------------- | ----------- | ------------ |
| GPU Power       | 40W         | 70W Peak     |
| Sustained Power | 40W         | 60W          |
| Temperature     | 80°C        | 88°C         |

---

## Thermal Observations

Cooling configuration:

* Cooler Boost Enabled
* CPU Undervolt: -150mV
* Repasted CPU and GPU

Observed behavior:

* Initial GPU Power: ~70W
* Initial Temperature: ~78°C
* Long-term Temperature: ~88°C
* Sustained GPU Power: ~60W With Cooling pad and coolermaster cryofuze 5 thermal paste

Conclusion:

The custom VBIOS successfully increases available GPU power, but long-term performance is constrained by the MSI GF63 cooling system.

---

## Disclaimer

This repository is provided for research, benchmarking, and educational purposes only.

Use at your own risk.
