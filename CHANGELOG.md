
### v2.1.3-odin3-nowebui (unofficial repackage)
  - Default config changed so power-saving ONLY applies while the screen is
    off. `low_power` (Android's Battery Saver toggle) and `manual`
    (`XBSctl start manual`) are now intentionally empty and do nothing;
    `boot` and `charging` remain empty as before. `screen_off` is the sole
    event carrying any restrictions. This guarantees battery level,
    charging state, and Battery Saver can never affect performance while
    the device is actively in use (e.g. gaming).
  - Module id changed from `XtremeBS` to `Odin3BS` and display name changed to
    "Odin 3 Battery Saver", so this installs as its own separate module
    (`/data/adb/modules/Odin3BS`) rather than colliding with, or being
    auto-updated over by, an upstream XtremeBS install. Internal binaries
    (`XtremeBSd`, `XBSctl`) and the `/data/local/tmp/XtremeBS/` data/config
    path are unchanged - only the module's own identity was renamed.
  - Removed the entire `webui/` directory and its httpd/CGI scripts. Nothing
    in this build binds to a port or runs a persistent local web server.
  - `action.sh` (the Magisk "Action" button) no longer starts httpd - it now
    just prints `XtremeBS.status` and the active config to the console.
  - Added `status`, `log`, and `config` subcommands to `XBSctl` so the same
    information the WebUI used to show can be read from any terminal.
  - `customize.sh` now writes a default v2 config on first install only,
    tuned for the AYN Odin 3 Ultra (Snapdragon 8 Elite: 2 Prime + 6
    Performance Oryon cores, no efficiency cluster). Uses `disable_cores=auto`
    / `handle_cores=auto` so the daemon's own cpuinfo_max_freq detection
    picks the Prime cores, rather than hardcoding core numbers that can
    differ by kernel build. `screen_off` applies light savings without
    touching Wi-Fi; `low_power` mirrors Android's Battery Saver toggle;
    `manual` is an opt-in "extreme" profile (deep doze, Wi-Fi off, GMS
    reniced) started with `XBSctl start manual`.
  - Removed `update.json` / `updateJson` so Magisk won't offer to "update"
    this build back to the stock version with the WebUI.

### v2.1.3
  - Added a fallback for kill_wifi to support devices that dont have rfkill support

### v2.1.2
  - Improved handling of manual
  - Added `notify` flag for those pesky notifications

### v2.1.1
  - Improved start for v2 configs. Now on boot, it activates events that should be active (charging, screen_off, low_power)
  - Fixed status checks for the WebUI
  - Fixed kill_wifi handling
  - Added bc (1.08.1) binary for upcoming battery prediction update

### v2.1.0
  - Improved WebUI to show the status of a few things
  - Improved WebUI to show the log amd allow copying to storage for easy bug reports
  - Logging will no longer fill up your storage
  - Improved reloading
  - Safe Mode is persistent until its turned off. (also you can enter safe mode using `safemode=1` in your config)
  - other minor improvements and bug fixes

### v2.0.0
  - Add event handling (different triggers, which makes the module dynamic)
  - Added support for custom events
  - Added support for Doze mode
  - Added the ability to disable the wifi radios
  - Added logging and log levels
  - Added a migration function, this will automatically convert your original config into the v2 config. just put `version=2` in your config file and reboot
  - Removed battery prediction, it was buggy and could use some work, it will be back in a later version.
  - Optimized CPU core handling.

### v1.0.6
  - add webui for easy config
  - attempt ksu and apatch support (no testing done, someone with these let me know if it works or not)
  - Samsung devices should no longer have SystemUI crashes

### v1.0.5
  - change low_ram default value to false

### v1.0.4

  - fix a bug where XtremeBS would continually enable when `trigger=boot` is set
  - math changed in battery time prediction
  - process handling now ensures that the
  nice level doesnt get changed behind us
  - proc_file will now take a nice level per process
  if you dont change your file, nice is 10
  nice levels are 0 (normal) - 19 (very nice)
  - added `keep_on_charge` option, this leads to extremely fast charging speeds and is only needed if using `trigger=auto`

### v1.0.3

  - add battery time prediction
  - removed undocumented function
  - removed old function from pre-v0.0.1
  - made app handling faster (still needs to be faster. WIP)

### v1.0.2

  - make requested changes for MMAR
  - configs are now located in `/data/local/tmp/XtremeBS/`

### v1.0.1

  - Add manual control

### v1.0.0

  - FIRST OFFICIAL RELEASE
  - fixed daemon command handling
  - fixed a bug in process handling

### v0.0.3

  - fixed a bug that prevented powersave from starting

### v0.0.2

  - minor improvements
  - fixed a bug.

### v0.0.1

  - initial release
