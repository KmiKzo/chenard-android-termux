#!/usr/bin/env bash
export DISPLAY="${DISPLAY:-:0}"

echo "Sprache waehlen / Dil secin:"
echo "1) System (Standard)"
echo "2) Deutsch"
echo "3) Tuerkce"
read -r -p "Auswahl [1-3, Enter=System]: " lang_choice

case "$lang_choice" in
2)
export LANG="de_DE.UTF-8"
export LC_ALL="de_DE.UTF-8"
export LANGUAGE="de_DE:de"
MSG_START="Starte XBoard / Chenard auf Deutsch..."
MSG_BYE="Sitzung beendet. Logout durchfuehren?"
;;
3)
export LANG="tr_TR.UTF-8"
export LC_ALL="tr_TR.UTF-8"
export LANGUAGE="tr_TR:tr"
MSG_START="XBoard / Chenard Turkce baslatiliyor..."
MSG_BYE="Oturum kapatildi. Cikis (logout) yapilsin mi?"
;;
*)
export LC_ALL="C.UTF-8"
unset LANGUAGE
MSG_START="Starting XBoard / Chenard..."
MSG_BYE="Session finished. Perform logout?"
;;
esac

echo "$MSG_START"

if [ -n "$TERMUX_VERSION" ] || [ -d "/data/data/com.termux" ]; then
export DISPLAY=":0"
pgrep -f "termux.x11" >/dev/null 2>&1 || { termux-x11 :0 >/dev/null 2>&1 & sleep 3; }
am start --user 0 -n com.termux.x11/com.termux.x11.MainActivity >/dev/null 2>&1
sleep 1
if command -v xset >/dev/null 2>&1; then
xset +fp "$PREFIX/share/fonts/misc/" 2>/dev/null
xset fp rehash 2>/dev/null
fi
pgrep -x "openbox" >/dev/null 2>&1 || openbox >/dev/null 2>&1 &
fi

ENGINE="$HOME/chenard/linux/xchenard"
[ -x "$ENGINE" ] || ENGINE="$HOME/chenard/xchenard"
[ -x "$ENGINE" ] || ENGINE="$(command -v xchenard)"

xboard -fcp "$ENGINE" -tc 5 -inc 2 -popupExitMessage true -font "fixed" -clockFont "fixed" -coordFont "fixed" -size "small" -saveSettingsOnExit false 2>/dev/null

echo ""
echo "$MSG_BYE"
echo "1) Logout / Session beenden"
echo "2) Im Terminal bleiben"
read -r -p "Auswahl [1-2]: " logout_choice

if [ "$logout_choice" = "1" ]; then
if [ -n "$TERMUX_VERSION" ] || [ -d "/data/data/com.termux" ]; then
pkill -x "openbox" 2>/dev/null
pkill -f "termux.x11" 2>/dev/null
fi
exit 0
fi
