# Vina Kernel — Changelog

All notable changes to the Vina Kernel will be documented in this file.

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
