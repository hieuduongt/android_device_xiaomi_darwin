# Device tree for POCO X8s (`darwin`)

**[English](#english) | [Tiếng Việt](#tiếng-việt)**

---

<a name="english"></a>
## English

AOSP device tree for **POCO X8s** (`darwin`, model `2609CPC5FG`), targeting **petalOS** `petal-23.2` (Android 16, based on LineageOS 23.2).

- **TWRP recovery:** [hieuduongt/twrp-darwin](https://github.com/hieuduongt/twrp-darwin)
- **TWRP device tree:** [hieuduongt/twrp_device_xiaomi_darwin](https://github.com/hieuduongt/twrp_device_xiaomi_darwin)

### Device specifications

| Spec | Details |
|---|---|
| SoC | Qualcomm Snapdragon SM7750 (`sun` platform) |
| Vendor | HyperOS 3 Global `OS3.0.308.0.WETMIXM`, SDK 35 |
| Kernel | Prebuilt GKI `6.6.118-android15-8` |
| Display | 1220×2656, 520 dpi, 120 Hz |
| Fingerprint | Ultrasonic under-display |
| NFC | ST21NFC |
| Partitions | A/B, Virtual A/B, dynamic `super` |

### Dependencies

| Path | Description |
|---|---|
| `device/xiaomi/sm8750-common` | SM8750 common tree (`lineage-23.2`) |
| `device/xiaomi/darwin-kernel` | Prebuilt kernel, DTB, DTBO and modules |
| `vendor/xiaomi/darwin` | Proprietary blobs (device) |
| `vendor/xiaomi/sm8750-common` | Proprietary blobs (common) |
| `hardware/xiaomi` | LineageOS Xiaomi hardware (`lineage-23.2`) |

### Build

```bash
source build/envsetup.sh
lunch petal_darwin-<release>-userdebug
m bacon
```

---

<a name="tiếng-việt"></a>
## Tiếng Việt

Device tree AOSP cho **POCO X8s** (`darwin`, mã máy `2609CPC5FG`), dùng để build **petalOS** `petal-23.2` (Android 16, nền LineageOS 23.2).

- **TWRP recovery:** [hieuduongt/twrp-darwin](https://github.com/hieuduongt/twrp-darwin)
- **Device tree TWRP:** [hieuduongt/twrp_device_xiaomi_darwin](https://github.com/hieuduongt/twrp_device_xiaomi_darwin)

### Thông số thiết bị

| Mục | Chi tiết |
|---|---|
| SoC | Qualcomm Snapdragon SM7750 (nền tảng `sun`) |
| Vendor | HyperOS 3 Global `OS3.0.308.0.WETMIXM`, SDK 35 |
| Kernel | GKI `6.6.118-android15-8` (prebuilt) |
| Màn hình | 1220×2656, 520 dpi, 120 Hz |
| Vân tay | Siêu âm dưới màn hình |
| NFC | ST21NFC |
| Phân vùng | A/B, Virtual A/B, dynamic `super` |

### Thành phần phụ thuộc

| Đường dẫn | Mô tả |
|---|---|
| `device/xiaomi/sm8750-common` | Common tree SM8750 (`lineage-23.2`) |
| `device/xiaomi/darwin-kernel` | Kernel, DTB, DTBO và module prebuilt |
| `vendor/xiaomi/darwin` | Blob độc quyền (thiết bị) |
| `vendor/xiaomi/sm8750-common` | Blob độc quyền (common) |
| `hardware/xiaomi` | Phần cứng Xiaomi của LineageOS (`lineage-23.2`) |

### Build

```bash
source build/envsetup.sh
lunch petal_darwin-<release>-userdebug
m bacon
```
