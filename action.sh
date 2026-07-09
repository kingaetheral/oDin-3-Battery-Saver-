#!/system/bin/sh
# Prints current status/config/log instead of launching a local web server.
# Nothing binds to any port here - this just reads plain files off disk.

CONF="/data/local/tmp/XtremeBS/XtremeBS.conf"
STATUS="/data/local/tmp/XtremeBS/XtremeBS.status"

echo "== XtremeBS status =="
if [ -f "$STATUS" ]; then
  cat "$STATUS"
else
  echo "(no status yet - daemon may not have run a cycle)"
fi

echo
echo "== Active config: $CONF =="
if [ -f "$CONF" ]; then
  cat "$CONF"
else
  echo "(config not found)"
fi

echo
echo "Use 'XBSctl start <event>', 'XBSctl stop <event>', 'XBSctl status',"
echo "'XBSctl log', or 'XBSctl config' from a terminal to manage this."
