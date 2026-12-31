# FALTU OS for moto g82 5G (rhodep)

Sync [FALTU OS](https://github.com/FaltuOS/android_manifest) first. Then add the device from the ROM folder, with the file that belongs to your branch:

| Branch of the ROM | File |
|---|---|
| `faltu-17-qpr2-stable` | `rhodep-stable.xml` |
| `faltu-17-qpr2` | `rhodep.xml` |

```bash
git clone https://github.com/Akkyhere/faltu_rhodep
mkdir -p .repo/local_manifests
cp faltu_rhodep/rhodep-stable.xml .repo/local_manifests/rhodep.xml
repo sync
bash faltu_rhodep/apply.sh   # after every sync
```

## Build

```bash
source build/envsetup.sh
export TARGET_PREBUILT_KERNEL_HEADERS=device/motorola/rhodep-kernel/6.1/kernel-uapi-headers.tar.gz
breakfast rhodep user
m faltu
```

## Credits

- [Motorola-Sedona61](https://github.com/Motorola-Sedona61) and [TheImposter65](https://github.com/TheImposter65): 6.1 kernel, rhodep device trees and hardware repos
- [Deivid21](https://gitlab.com/Deivid21): Motorola Camera
- [PixelOS](https://github.com/PixelOS-AOSP) and [LineageOS](https://github.com/LineageOS)
