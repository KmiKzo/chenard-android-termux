# Chenard Chess Engine (xchenard) fuer Android (Termux & X11)

Portierung und Anpassung fuer Android-Smartphones (getestet auf 6,7 Zoll) unter Termux, Termux:X11, Openbox und XBoard von **Ahmet Delice** - inklusive einkompiliertem Eroeffnungsbuch (openbook.cpp) und vorberechneten .egm-Endspieldatenbanken.

## Enthalten im Paket (Chenard-Backup.tar.gz)
- Engine: Selbstkompilierte ARM64-C++-Engine xchenard (mit integriertem Eroeffnungsbuch openbook.cpp)
- Endspieldatenbanken: Alle 10 vorberechneten .egm-Tabellen (wp.egm, wq.egm, wr.egm, wqbr.egm, wqbb.egm, wqbn.egm, wpbb.egm, wpbn.egm, wbwb.egm, wbwn.egm)
- Konfiguration: ~/schach.sh (-size "medium", cleanup-Trap), ~/.config/openbox/rc.xml & menu.xml, ~/.termux/termux.properties

## Hinweis zur Sprache auf Android (Termux)
Auf der Android-/Termux-Version laufen die XBoard-Menues auf Englisch (im nativen Termux-Build fehlt USE_NLS / GNU libintl, daher funktionieren deutsche und tuerkische XBoard-Menues auf Android aktuell nicht).

## Termux:X11 Empfohlene Einstellungen
- Bildschirmaufloesung: 620x650 (Benutzerdefiniert)
- Touchscreen-Eingabemodus: Simulated Touchpad

## Installation auf Android (Termux aus F-Droid)
1. pkg update && pkg upgrade -y
2. pkg install -y x11-repo
3. pkg install -y termux-x11-nightly openbox xboard clang make
4. termux-x11.apk installieren und Chenard-Backup.tar.gz entpacken: tar -xzf Chenard-Backup.tar.gz -C ~
5. chmod +x ~/schach.sh ~/chenard/linux/xchenard
6. Starten: ~/schach.sh (oder schach)

Originaler Chenard C++ Quellcode von Don Cross ( http://cosinekitty.com ).
