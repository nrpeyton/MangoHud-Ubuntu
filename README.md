# MangoHud for Ubuntu 26.04 LTS

Unofficial amd64 packages based on the Debian Games Team's packaging.

## Features

- MangoHud Classic and Next
- NVIDIA NVML support
- Vulkan and OpenGL support
- Optional CPU power monitoring (RAPL)

## Installation

Download the `mangohud` `.deb` from **Releases** and open it with Ubuntu's package installer.

## Steam launch options

| Version | Launch option |
|---------|---------------|
| Classic | `mangohud %command%` |
| Next | `mangohud-next %command%` |

## Notes

- 64-bit only.
- CPU power monitoring requires additional permissions. See `/usr/share/doc/mangohud/README.Debian`.
- Updates are manual.

## Licence and attribution

- [MangoHud](https://github.com/flightlessmango/MangoHud) — flightlessmango and contributors.
- Based on the [Debian Games Team's packaging](https://salsa.debian.org/games-team/mangohud) (version 0.8.2~rc2-1).
- Ubuntu packaging adaptations and build automation — Nicholas Peyton (MIT).

See [debian/copyright](debian/copyright) for copyright and licensing details.
