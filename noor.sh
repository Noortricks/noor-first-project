
#!/data/data/com.termux/files/usr/bin/bash

clear

G='\033[1;32m'
C='\033[1;36m'
P='\033[1;35m'
W='\033[1;37m'
R='\033[0m'

echo -e "${C}"
cat << "EOF"
 _   _  ___   ___  ____
| \ | |/ _ \ / _ \|  _ \
|  \| | | | | | | | |_) |
| |\  | |_| | |_| |  _ <
|_| \_|\___/ \___/|_| \_\

       N O O R   V 2
EOF

echo -e "${P}========================================${R}"
echo -e "${G}       NEON ANDROID TERMINAL${R}"
echo -e "${P}========================================${R}"

echo -e "${W}Date: $(date '+%d-%m-%Y')${R}"
echo -e "${W}Time: $(date '+%I:%M:%S %p')${R}"

if command -v termux-battery-status >/dev/null 2>&1; then
    BAT=$(termux-battery-status 2>/dev/null)
    PERCENT=$(echo "$BAT" | grep -o '"percentage":[[:space:]]*[0-9]*' | grep -o '[0-9]*')
    if [ -n "$PERCENT" ]; then
        echo -e "${G}Battery: ${PERCENT}%${R}"
    fi
fi

echo ""
echo -e "${C}========== NOOR SOCIAL LINKS ==========${R}"
echo -e "${G}WhatsApp: +92 332 9598478${R}"
echo -e "${G}Facebook: Noor Tricks${R}"
echo -e "${C}======================================${R}"

echo ""
echo -e "${C}========== NOOR CONTROL MENU ==========${R}"
echo -e "${G}1.${W} System Information"
echo -e "${G}2.${W} Storage Information"
echo -e "${G}3.${W} Network Information"
echo -e "${G}4.${W} Refresh Banner"
echo -e "${G}5.${W} Normal Shell"
echo -e "${G}6.${W} Exit"
echo -e "${C}======================================${R}"

read -p "NOOR >> Select option: " choice

case "$choice" in
    1)
        uname -a
        ;;
    2)
        df -h "$HOME"
        ;;
    3)
        ip addr 2>/dev/null || ifconfig 2>/dev/null || echo "Network tools unavailable."
        ;;
    4)
        exec bash "$HOME/noor.sh"
        ;;
    5)
        exec bash
        ;;
    6)
        echo -e "${P}NOOR TERMINAL CLOSED.${R}"
        exit
        ;;
    *)
        echo -e "${G}Invalid option.${R}"
        ;;
esac

echo ""
echo -e "${P}NOOR TERMINAL V2${R}"
