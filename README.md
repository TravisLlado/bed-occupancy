# Bed Occupancy

Detects whether a bed is occupied using flat-flex (force-sensitive) sensors read by an ESP32-C3.

## Current demo

Four sensors, one LED:

| Signal | Pin | Notes |
|---|---|---|
| Sensor 0 | GPIO0 (ADC1_CH0) | Right side. Each sensor sits between 3.3V and its pin, with its own 1k pulldown and 0.1 µF to ground. Near 0 = no contact, higher = more pressure |
| Sensor 1 | GPIO1 (ADC1_CH1) | Right side |
| Sensor 2 | GPIO3 (ADC1_CH3) | Left side |
| Sensor 3 | GPIO4 (ADC1_CH4) | Left side |
| Onboard LED | GPIO8 | Active low. On while either side is occupied |

GPIO2 is skipped because it's a strapping pin (pulling it low at boot can stop the board from booting). GPIO5 is skipped because it's on ADC2, which is unreliable on the C3.

The main loop samples all four sensors at 100 Hz and averages each sensor over 1 s windows (100 samples). Averaging cuts ADC and supply-rail noise, and a 1 s window spans a whole number of 50 Hz and 60 Hz mains cycles, so hum pickup cancels. Once per window, each sensor's average (12-bit, 0–4095) goes through a hysteresis filter with its own pair of cutoffs:

- above `high` → **occupied**
- below `low` → **unoccupied**
- in between → keeps its previous state

Each side of the bed is occupied while either of its two sensors is (sides are assigned in `SENSOR_SIDES` in `src/config.h`). The LED is on while either side is occupied.

Each sensor has its own default cutoffs, set in `src/config.h`. They all start at `low` 20, `high` 50. Empty, the sensors read 1–7. A pressed sensor reads roughly 80–2000. When you're sitting up, one sensor on a side can drop back to the noise floor while the other one carries the side.

You can change them at runtime, per sensor (see below).

## Console (USB serial + web console)

The same commands work over USB serial (`pio device monitor`) and in the browser at **http://bedoccupancy.local/** (or the IP address printed at boot). The web console is a plain terminal page from [WebConsole](https://github.com/TravisLlado/WebConsole): output on a dark background and a command line at the bottom, with Up/Down to recall earlier commands. Once per second, both print one line: the local time the window finished (`--:--:--` until the clock has been set), the average reading of S0–S3, and each side's state:

```
23:14:07 |  576  125    2    2 | L ---  R OCC
```

| Command | What it does |
|---|---|
| `set <0-3\|all> <low\|high> <value>` | Set a cutoff in raw ADC counts, e.g. `set 2 high 60`. `low` must stay below `high` |
| `show` | Print the software version, every sensor's cutoffs, the bed's last-in-bed time, uptime with the last reset reason, the current occupied streak, and the latest readings |
| `defaults` | Restore the default cutoffs on all sensors |
| `help` | List commands |

Cutoffs you set are saved to flash (NVS) along with the software version, which is the UTC time `src/main.cpp` was compiled. At boot, saved cutoffs are loaded only if the version saved with them is at least as new as the running firmware. Otherwise the firmware overwrites them with its own defaults and prints that it did. So:

- Cutoffs survive reboots, and reflashing the same build.
- Flashing a newer build resets them to the defaults in `src/config.h`, even if the defaults didn't change. Copy tuned values you want to keep into `config.h` first.
- Flashing an older build keeps them.

The version changes whenever `main.cpp` is recompiled: after a change to it, `config.h` or the build flags, or after a clean build. Rebuilding unchanged code keeps it. The version and git commit print at boot and with `show`.

Wi-Fi credentials come from the shared `credentials.h`, found through the `CREDENTIALS_INCLUDE` environment variable (same setup as the blinds and thermostat projects). Sensing doesn't depend on Wi-Fi: if the network is down, the sensors and LED keep working, and the board retries the connection every 60 s (`WIFI_RETRY_INTERVAL_MS` in `src/config.h`).

### Automatic restarts

The board restarts itself when:

- **WiFi has been down for 5 minutes** (`WIFI_RESTART_TIMEOUT_MS`), counted from boot or from when the connection dropped. During a long outage it restarts every 5 minutes until the network is back, and each restart resets `lastInBed` to 0.
- **The program hangs**: a watchdog resets the board if the main loop stops for 30 s (`WATCHDOG_TIMEOUT_S`).
- **The program crashes**: it resets immediately.

The reason for the last reset prints at boot and with `show`. A WiFi restart shows as `software restart`, as does the restart after an OTA upload.

### ADC note

With 11 dB attenuation the ESP32-C3 ADC is accurate to about 2.5V and saturates around 2.9V or higher. With 1k pulldowns, the readings seen so far top out around 2000 (about 1.6V), well inside the accurate range. Occupancy is decided near the bottom of the range, where an empty sensor reads 1–7.

## HTTP interface (for other nodes)

Other boards read the current state with a plain HTTP GET, up to once per second:

```
GET http://bedoccupancy.local/state
```

```json
{"left":false,"right":true,"time":1763512345,"lastInBed":1763512345,"lastInBedLocal":"2025-11-18 16:32:25"}
```

| Field | Meaning |
|---|---|
| `left`, `right` | Whether that side of the bed is occupied |
| `time` | When the measurement was taken (end of its 1 s averaging window), Unix seconds UTC. `null` until the clock has been set from NTP after boot |
| `lastInBed` | Last time the bed (either side) had been occupied for 5 minutes or longer. `0` at boot. Seconds since boot until the clock is set from NTP, then Unix seconds UTC |
| `lastInBedLocal` | `lastInBed` in human-readable form: local time `YYYY-MM-DD HH:MM:SS` (same timezone as the console). `"N s after boot"` until the clock is set from NTP, `null` when `lastInBed` is `0` |

**Last in bed.** If at least 5 minutes (`IN_BED_MIN_MS` in `src/config.h`) have passed since the bed was last empty (neither side occupied), `lastInBed` updates to now every second. Get in at 12:00 and it reads 12:05 at 12:05, then tracks the current time while either of you stays. Once both sides are empty at 13:00, it holds 13:00 until the bed is next occupied for 5 minutes straight. The value starts at 0 on every boot. It's stored as seconds since boot, and once NTP sets the clock it's published shifted by the offset between time since boot and real time, so a stretch recorded before the sync still reports the right time. A reboot mid-stretch restarts the 5-minute count.

- Status 200 with `Content-Type: application/json` and `Cache-Control: no-store`.
- Status 503 with `{"error":"starting"}` for the first second after boot, before the first measurement window completes.
- A fresh measurement is published every second, so `time` should never be more than about a second behind the requester's clock. An older `time` means the board has stalled, and the reading shouldn't be trusted.
- Clients that can't resolve mDNS `.local` names can use the IP address printed at boot. A DHCP reservation keeps it fixed.

## Clock

There's no battery-backed clock, so the board sets its time from NTP (`pool.ntp.org`, `time.nist.gov`) once Wi-Fi joins. That's the same approach as the blinds controller, with the same `PST8PDT` timezone rules, so DST is handled onboard. It forces a re-sync every night at 02:00 local, on top of the background re-sync SNTP does every few hours. Unlike the blinds controller, nothing waits on NTP: sensing starts at boot, and `time` is `null` until the first sync. A failed nightly sync is logged and the clock keeps running from its last sync.

## Build & flash

Uploads go over WiFi with ArduinoOTA, to `bedoccupancy.local`:

```sh
pio run -t upload        # over WiFi (same as -t upload_ota)
pio run -t upload_usb    # over USB, serial port auto-detected
pio device monitor
```

In the PlatformIO sidebar the same two uploads are under the `demo` env's **Custom** folder: **Upload OTA** and **Upload USB**. `ota_upload.py` reads `OTA_PASSWORD` from the shared `credentials.h`, the same file the firmware reads it from.

The board starts listening for OTA once WiFi joins. While an upload runs, sensing pauses; when it's done the board reboots into the new firmware. A new firmware has to run for 60 s (`OTA_CONFIRM_MS` in `src/config.h`) before it's marked good. If it crashes or reboots before then, the bootloader rolls back to the previous firmware, so a bad upload can't lock out further OTA updates.

**The first time**, flash over USB (`pio run -t upload_usb`), since the firmware already on the board doesn't listen for OTA yet.
