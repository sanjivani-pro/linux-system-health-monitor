#!/bin/bash

# =====================================
# Colors
# =====================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# =====================================
# Linux System Health Monitor
# =====================================

show_header() {

    echo -e "${GREEN}=======================================${NC}"
    echo -e "${GREEN} Linux System Health Monitor ${NC}"
    echo -e "${GREEN}=======================================${NC}"

    echo ""
    echo -e "${GREEN}Hello, Welcome!${NC}"

}

# =====================================
# Date & Time
# =====================================

show_date() {

    echo ""
    echo -e "${CYAN}Current Date and Time${NC}"
    date

}

# =====================================
# Current User
# =====================================

show_user() {

    echo ""
    echo -e "${CYAN}Current User:${NC}"
    whoami

}

# =====================================
# Hostname
# =====================================

show_hostname() {

    echo ""
    echo -e "${CYAN}Hostname:${NC}"
    hostname

}

# =====================================
# System Uptime
# =====================================

show_uptime() {

    echo ""
    echo -e "${CYAN}System Uptime:${NC}"
    uptime

}

# =====================================
# Memory Usage
# =====================================

show_memory() {

    TOTAL_RAM=$(free -h | grep Mem | awk '{print $2}')
    USED_RAM=$(free -h | grep Mem | awk '{print $3}')
    FREE_RAM=$(free -h | grep Mem | awk '{print $4}')
    AVAILABLE_RAM=$(free -h | grep Mem | awk '{print $7}')

    echo ""

    printf "${CYAN}%s${NC}\n" "----------------------------------------"
    printf "${CYAN}%s${NC}\n" "             Memory Usage               "
    printf "${CYAN}%s${NC}\n" "----------------------------------------"

    printf "%-15s : %s\n" "Total RAM" "$TOTAL_RAM"
    printf "%-15s : %s\n" "Used RAM" "$USED_RAM"
    printf "%-15s : %s\n" "Free RAM" "$FREE_RAM"
    printf "%-15s : %s\n" "Available RAM" "$AVAILABLE_RAM"

}

# =====================================
# Disk Usage
# =====================================

show_disk() {

    TOTAL_DISK=$(df -h | grep "/dev/sdd" | awk '{print $2}')
    USED_DISK=$(df -h | grep "/dev/sdd" | awk '{print $3}')
    AVAILABLE_DISK=$(df -h | grep "/dev/sdd" | awk '{print $4}')
    USAGE_PERCENT=$(df -h | grep "/dev/sdd" | awk '{print $5}' | tr -d '%')

    echo ""

    printf "${CYAN}%s${NC}\n" "----------------------------------------"
    printf "${CYAN}%s${NC}\n" "              Disk Usage                "
    printf "${CYAN}%s${NC}\n" "----------------------------------------"

    printf "%-15s : %s\n" "Total Disk" "$TOTAL_DISK"
    printf "%-15s : %s\n" "Used Disk" "$USED_DISK"
    printf "%-15s : %s\n" "Available Disk" "$AVAILABLE_DISK"
    printf "%-15s : %s\n" "Usage" "${USAGE_PERCENT}%"

if [ $USAGE_PERCENT -gt 80 ]
then
    printf "%-15s : ${RED}%s${NC}\n" "Disk Status" "🔴 HIGH USAGE"
else
    printf "%-15s : ${GREEN}%s${NC}\n" "Disk Status" "🟢 HEALTHY"
fi

}

# =====================================
# CPU Information
# =====================================

show_cpu() {

    CPU_ARCH=$(lscpu | grep "Architecture" | awk '{print $2}')
    CPU_COUNT=$(lscpu | grep "^CPU(s):" | awk '{print $2}')
    CPU_VENDOR=$(lscpu | grep "Vendor ID" | awk '{print $3}')
    CPU_MODEL=$(lscpu | grep "Model name" | cut -d':' -f2 | xargs)

    echo ""

    printf "${CYAN}%s${NC}\n" "----------------------------------------"
    printf "${CYAN}%s${NC}\n" "            CPU Information             "
    printf "${CYAN}%s${NC}\n" "----------------------------------------"

    printf "%-15s : %s\n" "Architecture" "$CPU_ARCH"
    printf "%-15s : %s\n" "CPU(s)" "$CPU_COUNT"
    printf "%-15s : %s\n" "Vendor" "$CPU_VENDOR"
    printf "%-15s : %s\n" "Model" "$CPU_MODEL"

}

log_message() {

    mkdir -p logs

    LOG_FILE="logs/activity.log"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"

}

generate_report() {

    mkdir -p reports

    TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

    REPORT_FILE="reports/health_report_${TIMESTAMP}.txt"

echo > "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"
echo "        Linux System Health Monitor" >> "$REPORT_FILE"
echo "==========================================" >> "$REPORT_FILE"
echo >> "$REPORT_FILE"
echo "Generated On : $(date)" >> "$REPORT_FILE"
echo "Current User : $(whoami)" >> "$REPORT_FILE"
echo "Hostname     : $(hostname)" >> "$REPORT_FILE"
echo "System Uptime : $(uptime -p)" >> "$REPORT_FILE"
show_memory >> "$REPORT_FILE"
show_disk >> "$REPORT_FILE"
show_cpu >> "$REPORT_FILE"

log_message "Report Generated Successfully"

echo
echo "✅ Report Generated Successfully!"
echo "📄 Saved to: $REPORT_FILE"

}

show_menu() {

    clear

    echo "========================================="
    echo "      Linux System Health Monitor"
    echo "========================================="
    echo

    echo "1. Full Health Monitor"
    echo "2. Memory Usage"
    echo "3. Disk Usage"
    echo "4. CPU Information"
    echo "5. Generate Report"
    echo "6. Exit"

    echo
    echo -n "Enter your choice: "
    read CHOICE

if [ "$CHOICE" = "1" ]
then
    main

elif [ "$CHOICE" = "2" ]
then
    show_memory
    log_message "Memory Information Viewed"

elif [ "$CHOICE" = "3" ]
then
    show_disk
    log_message "Disk Information Viewed"

elif [ "$CHOICE" = "4" ]
then
    show_cpu
    log_message "CPU Information Viewed"

elif [ "$CHOICE" = "5" ]
then
    generate_report

elif [ "$CHOICE" = "6" ]
then
    echo
    echo "👋 Thank you for using Linux System Health Monitor!"
    exit

else
    echo
    echo "❌ Invalid Choice!"
fi

}

# =====================================
# Main Function
# =====================================

main() {

    show_header
    show_date
    show_user
    show_hostname
    show_uptime
    show_memory
    show_disk
    show_cpu

}

if [ "$1" = "memory" ]
then

    show_memory
    log_message "Memory Information Viewed"


elif [ "$1" = "disk" ]
then

    show_disk
    log_message "Disk Information Viewed"

elif [ "$1" = "cpu" ]
then

    show_cpu
    log_message "CPU Information Viewed"

elif [ "$1" = "report" ]
then

    generate_report

else

    show_menu

fi

