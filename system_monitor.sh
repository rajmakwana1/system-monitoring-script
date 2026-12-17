
#!/bin/bash

# System Monitoring and Alerting Script

# Thresholds in percentage
DISK_THRESHOLD=80
MEMORY_THRESHOLD=80

# Log file
LOG_FILE="./system_monitor.log"

# Function to display and log messages
log_message() {
    local MESSAGE="$1"

    echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" | tee -a "$LOG_FILE"
}

echo "=========================================="
echo "       SYSTEM MONITORING REPORT"
echo "=========================================="

log_message "System monitoring started."

# ==========================================
# 1. DISK USAGE MONITORING
# ==========================================

echo ""
echo "Checking Disk Usage..."

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Current Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    log_message "WARNING: Disk usage is HIGH: ${DISK_USAGE}%"
else
    log_message "OK: Disk usage is normal: ${DISK_USAGE}%"
fi

# ==========================================
# 2. MEMORY USAGE MONITORING
# ==========================================

echo ""
echo "Checking Memory Usage..."

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($2-$7)/$2*100}')

echo "Current Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
    log_message "WARNING: Memory usage is HIGH: ${MEMORY_USAGE}%"
else
    log_message "OK: Memory usage is normal: ${MEMORY_USAGE}%"
fi

# ==========================================
# 3. TOP CPU CONSUMING PROCESSES
# ==========================================

echo ""
echo "Top 5 CPU Consuming Processes:"

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

# ==========================================
# 4. TOP MEMORY CONSUMING PROCESSES
# ==========================================

echo ""
echo "Top 5 Memory Consuming Processes:"

ps -eo pid,comm,%mem --sort=-%mem | head -n 6

# ==========================================
# 5. MONITORING COMPLETED
# ==========================================

echo ""
log_message "System monitoring completed."

echo "=========================================="
echo "          MONITORING FINISHED"
echo "=========================================="

