# Android Device Tree for POCO X8s (`darwin`)

**[English](#english) | [Tiếng Việt](#tiếng-việt)**

---

<a name="english"></a>
## English

AOSP / LineageOS 23.2 / **petalOS** (`petal-23.2`, Android 16) device tree for **POCO X8s** (`darwin`, model `2609CPC5FG`).

- **TWRP project & releases:** [hieuduongt/twrp-darwin](https://github.com/hieuduongt/twrp-darwin)
- **TWRP device tree:** [hieuduongt/twrp_device_xiaomi_darwin](https://github.com/hieuduongt/twrp_device_xiaomi_darwin)

### Device Specifications

| Spec | Details |
|---|---|
| SoC | Qualcomm Snapdragon SM7750 (`sun` platform, SM8750-common HALs) |
| Stock Base | HyperOS 3 Global (`OS3.0.308.0.WETMIXM`), vendor SDK 35 |
| Kernel | Prebuilt GKI `6.6.118-android15-8` |
| Display | 1220×2656, 520 dpi, 120 Hz |
| Fingerprint | Ultrasonic UDFPS (`qcom_us`, center `610\|1970`, radius `81`) |
| NFC | ST21NFC (`android.hardware.nfc-service-st`) |
| Partitions | A/B, Virtual A/B, `super` 13,690,208,256 bytes |

### Dependencies

This device tree requires:
- Common tree: `device/xiaomi/sm8750-common` (based on `xiaomi-haotian-devs/android_device_xiaomi_sm8750-common`, branch `lineage-23.2`)
- Prebuilt kernel & modules: `device/xiaomi/darwin-kernel`
- Proprietary vendor blobs: `vendor/xiaomi/darwin` and `vendor/xiaomi/sm8750-common` (extracted from stock `OS3.0.308.0.WETMIXM` via `extract-files.py`)
- Xiaomi hardware repo: `hardware/xiaomi` (`lineage-23.2`)

### Build

```bash
source build/envsetup.sh
lunch petal_darwin-<release>-userdebug
m bacon -j$(nproc)
```

---

<a name="tiếng-việt"></a>
## Tiếng Việt

Device tree AOSP / LineageOS 23.2 / **petalOS** (`petal-23.2`, Android 16) cho **POCO X8s** (`darwin`, mã máy `2609CPC5FG`).

- **Project TWRP & bản build sẵn:** [hieuduongt/twrp-darwin](https://github.com/hieuduongt/twrp-darwin)
- **Device tree TWRP:** [hieuduongt/twrp_device_xiaomi_darwin](https://github.com/hieuduongt/twrp_device_xiaomi_darwin)

### Thông số thiết bị

| Mục | Chi tiết |
|---|---|
| SoC | Qualcomm Snapdragon SM7750 (nền tảng `sun`, dùng chung HAL `sm8750-common`) |
| ROM gốc làm nền | HyperOS 3 Global (`OS3.0.308.0.WETMIXM`), vendor SDK 35 |
| Kernel | Prebuilt GKI `6.6.118-android15-8` |
| Màn hình | 1220×2656, 520 dpi, 120 Hz |
| Vân tay | Siêu âm dưới màn hình UDFPS (`qcom_us`, tâm `610\|1970`, bán kính `81`) |
| NFC | ST21NFC (`android.hardware.nfc-service-st`) |
| Phân vùng | A/B, Virtual A/B, `super` 13.690.208.256 byte |

### Các thành phần phụ thuộc

Device tree này cần đi kèm:
- Common tree: `device/xiaomi/sm8750-common` (dựa trên `xiaomi-haotian-devs/android_device_xiaomi_sm8750-common`, nhánh `lineage-23.2`)
- Kernel & module prebuilt: `device/xiaomi/darwin-kernel`
- Proprietary vendor blobs: `vendor/xiaomi/darwin` và `vendor/xiaomi/sm8750-common` (extract từ ROM gốc `OS3.0.308.0.WETMIXM` bằng `extract-files.py`)
- Repo phần cứng Xiaomi: `hardware/xiaomi` (`lineage-23.2`)

### Hướng dẫn Build

```bash
source build/envsetup.sh
lunch petal_darwin-<release>-userdebug
m bacon -j$(nproc)
```
