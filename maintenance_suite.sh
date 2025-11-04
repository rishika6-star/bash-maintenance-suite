#!/bin/bash
# maintenance_suite.sh - Master menu for system maintenance

while true; do
    clear
    echo "=============================="
    echo "🛠️  Bash System Maintenance Suite"
    echo "=============================="
    echo "1️⃣  Run Backup"
    echo "2️⃣  Run System Cleanup"
    echo "3️⃣  Monitor Logs"
    echo "4️⃣  Exit"
    echo "------------------------------"
    read -p "Enter your choice [1-4]: " choice

    case $choice in
        1)
            bash backup.sh
            read -p "Press Enter to continue..."
            ;;
        2)
            bash system_update.sh
            read -p "Press Enter to continue..."
            ;;
        3)
            bash log_monitor.sh
            read -p "Press Enter to continue..."
            ;;
        4)
            echo "👋 Exiting Maintenance Suite. Goodbye!"
            exit 0
            ;;
        *)
            echo "❌ Invalid choice! Try again."
            read -p "Press Enter to continue..."
            ;;
    esac
done
