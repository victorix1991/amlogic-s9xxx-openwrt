# OpenWrt for Phicomm N1 and Dell Wyse 3040

Fork of [ophub/amlogic-s9xxx-openwrt](https://github.com/ophub/amlogic-s9xxx-openwrt). See upstream for full documentation.

One workflow builds both images from ImmortalWrt master with the same application set.

| Item | Phicomm N1 | Dell Wyse 3040 |
|---|---|---|
| Platform | s905d (aarch64), ophub packaging | x86_64, UEFI |
| Kernel | 6.12.y | ImmortalWrt x86 default |
| Image | `openwrt_immortalwrt_amlogic_s905d_*.img.gz` | `openwrt_immortalwrt_wyse3040_x86-64_*.img.gz` (squashfs, combined EFI) |

Defaults (bypass gateway, both images):

| Item | Value |
|---|---|
| LAN | static 10.0.0.253/24 |
| Gateway / DNS | 10.0.0.1 |
| DHCP on LAN | off |
| Login | root / password |

Packages: HomeProxy (sing-box), podman, cloudflared, OpenList, aria2 + AriaNg, msd_lite, diskman, ttyd, dnsmasq-full.
The shared list is `config/shared/packages.list`; device-specific packages are in `config/immortalwrt_master/config` (N1) and `config/immortalwrt_master/wyse3040.config` (Wyse 3040).

Build: run **Build OpenWrt system image** in Actions with default inputs (`device: all`). Images are published in Releases.
