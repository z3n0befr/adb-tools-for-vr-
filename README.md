# vr: Meta Quest toolbox

Control a Meta Quest from a Linux terminal (including a Chromebook) with adb.
Check playtime, change refresh rate and resolution, record video, and more.

## Requirements

- A Meta Quest with Developer Mode turned on
- Linux with `adb`
- A USB data cable

## Install

Paste this into your terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/isz3n0befr/quest-vr/main/install.sh | bash
```

Then:

1. Shut down Linux and reopen it (or log out and back in).
2. Plug in your Quest. On a Chromebook, turn on its USB switch in Linux settings.
3. Put the headset on and tap **Allow**.
4. Run `vr status`.

If `curl` is missing, run `sudo apt update && sudo apt install -y curl` first.

To update, run the install line again. To remove: `sudo rm /usr/local/bin/vr /etc/udev/rules.d/51-quest.rules`

## Commands

| Command | What it does |
|---|---|
| `vr help` / `vr menu` | List commands / interactive mode |
| `vr info [game]` | Version, install date, playtime |
| `vr top` / `vr games` | Most played / installed games |
| `vr status` / `vr settings` | Headset status / changed settings |
| `vr live` | Stats in the terminal |
| `vr hud on\|off\|setup` | Stats in the headset (needs OVR Metrics Tool) |
| `vr play\|stop\|restart <game>` | Control games |
| `vr install file.apk` | Install an app |
| `vr hz 90` | Refresh rate |
| `vr res low\|normal\|high` | Render resolution |
| `vr fov 0-4` | Foveation (edge blur), 0 is sharpest |
| `vr cpu 0-5` / `vr gpu 0-5` | Performance levels |
| `vr preset boost\|quality\|battery\|movie` | Groups of settings |
| `vr rec start\|stop` | Record video |
| `vr rec shape\|fps\|quality\|smooth\|eye\|fov` | Recording settings |
| `vr shot` / `vr timelapse 5 20` | Screenshots |
| `vr pull` | Copy videos and screenshots to the computer |
| `vr wifi [off]` | Wireless adb |
| `vr type "text"` | Type into the headset |
| `vr clear` / `vr reboot` | Undo settings |

## Notes

- Tried on a Quest 3S: `status`, `info`, `top` and `hz`. Other commands are less tested.
- Some settings, including recording FOV, FPS and eye, are unofficial and may do nothing.
- Playtime comes from Android's usage log and may differ from Meta's numbers.
- Higher performance settings use more battery and make more heat.
- Only use `vr wifi` on a network you trust.
- Not affiliated with or endorsed by Meta. Use at your own risk.
