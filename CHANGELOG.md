## [0.1.3] — 2026-12-04

### Security
- Backported the fix for CVE-2026-139281.
- Fixed integer truncation in IPv6 Netfilter.

### Added
- Automated boot image packaging script.

### Validation
- Successfully compiled kernel and modules.
- Preserved all exported symbols and CRCs.
- Verified kernel and ramdisk integrity.
- Successfully booted on Motorola Moto G7 Play.
- Preserved SELinux enforcing mode.
- Verified initial Wi-Fi functionality.

### Known limitations
- Extended stability testing remains pending.

## [0.1.2] — 2026-12-04

### Changed
- Updated Linux stable base from 4.9.206 to 4.9.208.
- Integrated upstream stability and reliability fixes.
- Improved xHCI shutdown handling.
- Integrated PSCI polling improvements for ARM64.
- Annotated concurrent hrtimer state accesses while preserving Qualcomm-specific PINNED state handling.
- Integrated TCP socket lookup race fixes.
- Improved quota statistics overflow handling.

### Compatibility
- Introduced Vina-specific networking KABI compatibility handling.
- Restored original networking symbol CRCs.
- Preserved compatibility with the original Qualcomm WLAN module.
- Retained vendor-specific thermal management.
- Preserved mandatory kernel module signature verification.

### Validation
- Successfully compiled and booted on Motorola Moto G7 Play (XT1952-2).
- Verified structure size, alignment and member offsets.
- Verified boot image kernel and ramdisk integrity.
- Successfully tested Wi-Fi connectivity.

### Known limitations
- Wi-Fi remains limited to the 2.4 GHz band.
- The dqstats symbol CRC differs from the previous release.
- Extended stability testing remains pending.## [Unreleased]

### Changed
- Updated Linux stable base to 4.9.207.
- Adapted xHCI shutdown handling.
- Integrated ELF local symbol handling in modpost.
- Preserved vendor-specific thermal management.

### Validation
- Preserved all previously exported symbol CRCs.
- Successfully booted on Motorola Moto G7 Play.
- Confirmed 46 loaded kernel modules.
- Confirmed SELinux enforcing mode.

## [0.1.1] — 2026-12-03

### Security
- Restricted unprivileged access to kernel logs.
- Backported the fix for CVE-2021-0920.
- Preserved mandatory kernel module signature verification.
- Preserved SELinux enforcing mode.

### Changed
- Backported UNIX socket SCM infrastructure improvements.

### Validation
- Successful boot on Motorola Moto G7 Play (channel).
- All previous exported symbol CRCs preserved.
- Seven new exported symbols introduced.
- No regressions reported during initial hardware testing.

## [0.1.0] — 2026-12-03

### Added
- Initial Vina Kernel based on Motorola Linux 4.9.206.
- Custom kernel identification: `4.9.206-vina`.
- Dedicated channel defconfig.
- Reproducible kernel build script.
- Original Motorola public module-signing certificate.

### Fixed
- Python 3 compatibility for the GCC wrapper.
- Duplicate yylloc declaration in DTC.
- Device Tree compilation using an external DTC.

### Validation
- Successfully compiled ARM32 kernel.
- Validated the base DTB and nine DTBO overlays.
- Verified all 47 original Motorola module signatures.
- Verified 3,416 module symbol references without mismatches.
- Successfully booted stock Android 10.
- Confirmed 46 loaded kernel modules.
- Confirmed SELinux enforcing mode.
