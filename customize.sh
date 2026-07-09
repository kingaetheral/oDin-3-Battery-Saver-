SKIPMOUNT=false
PROPFILE=false
POSTFSDATA=false
LATESTARTSERVICE=true

ui_print "  Settings permissions"
set_perm_recursive $MODPATH 0 0 0755 0755
set_perm $MODPATH/system/bin/bash 0 0 0755
set_perm $MODPATH/system/bin/bc 0 0 0755

# Drop a v2 config tailored for the AYN Odin 3 Ultra (Snapdragon 8 Elite,
# 2 Prime + 6 Performance Oryon cores) the first time this is installed.
# Only writes it if one isn't already there, so reinstalling/updating the
# module will never clobber a config you've already edited.
CONF_DIR="/data/local/tmp/XtremeBS"
CONF_FILE="$CONF_DIR/XtremeBS.conf"
if [ ! -s "$CONF_FILE" ]; then
  ui_print "  Writing default Odin 3 Ultra config (screen-off only)"
  mkdir -p "$CONF_DIR"
  cat > "$CONF_FILE" << 'EOF'
# XtremeBS config - AYN Odin 3 Ultra (Snapdragon 8 Elite) profile
# No WebUI is installed. Edit this file directly (any text/terminal app,
# or a root file manager), or use the CLI:
#   XBSctl status   -> current core/wifi state
#   XBSctl log      -> tail the log file
#   XBSctl config   -> print this file
#
# This build ONLY applies power-saving while the screen is off. Boot,
# charging, Android's Battery Saver toggle, and manual mode are all
# intentionally left as no-ops below so nothing ever restricts performance
# while you're actively using/gaming on the device - screen-on always means
# full performance, full Wi-Fi, no core restrictions, regardless of battery
# level or charging state.
#
# This device has 2 Prime Oryon cores (highest clocked) and 6 Performance
# Oryon cores, with no separate low-power/efficiency cluster. "auto" for
# disable_cores/handle_cores below tells the daemon to detect the Prime
# cores itself via cpuinfo_max_freq, which is more reliable than hardcoding
# cpu numbers since core enumeration order can vary by kernel build.
version=2
delay=3
log_file=/data/local/tmp/XtremeBS/XtremeBS.log
log_level=1
notify=true

# boot: intentionally empty - no restrictions at startup
boot={
}

# charging: intentionally empty - no restrictions while plugged in
charging={
}

# screen_off: the ONLY event that applies any power-saving in this build
screen_off={
disable_cores=auto
handle_cores=auto
doze=light
}

# low_power: intentionally empty - toggling Android's Battery Saver has
# no effect here, so it can never restrict performance mid-session
low_power={
}

# manual: intentionally empty - `XBSctl start manual` does nothing in this
# build, since only screen_off should ever engage power-saving
manual={
}
EOF
fi
