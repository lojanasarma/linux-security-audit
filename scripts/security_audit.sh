# 1. Setup paths & timestamp
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_FILE="$BASE_DIR/sample_logs/auth.log"
REPORT_DIR="$BASE_DIR/reports"
ARCHIVE_DIR="$BASE_DIR/archives"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/security_report_$TIMESTAMP.txt"
mkdir -p "$REPORT_DIR" "$ARCHIVE_DIR"
# 2. Run all checks and save output into REPORT_FILE
{
    echo "============================================================"
    echo "          LINUX SECURITY AUDIT REPORT"
    echo "============================================================"
    echo "Generated On : $(date)"
    echo "Hostname     : $(hostname)"
    echo "Current User : $(whoami)"
    echo "System Info  : $(uname -a)"
    echo "============================================================"
    echo ""
    echo "[1] AUTHENTICATION & LOG THREAT ANALYSIS"
    echo "------------------------------------------------------------"
    if [ -f "$LOG_FILE" ]; then
        echo "Target Log File       : $LOG_FILE"
        echo "Total Log Lines       : $(wc -l < "$LOG_FILE")"
        echo "Failed Login Attempts : $(grep -c "Failed password" "$LOG_FILE")"
        echo "Errors/Warnings       : $(grep -icE "ERROR|WARNING|Timeout" "$LOG_FILE")"
        echo ""
        echo "Top Attacking IP Addresses:"
        grep "Failed password" "$LOG_FILE" | awk '{for(i=1;i<=NF;i++) if($i=="from") print $(i+1)}' | sort | uniq -c | sort -rn
        echo ""
        echo "Error / Warning / Timeout Events:"
        grep -iE "ERROR|WARNING|Timeout" "$LOG_FILE"
    else
        echo "WARNING: Log file not found at $LOG_FILE"
    fi
    echo ""
    echo "[2] FILE SYSTEM & PERMISSION AUDIT"
    echo "------------------------------------------------------------"
    echo "Files modified in last 24h:"
    find "$BASE_DIR" -type f -mtime -1
    echo ""
    echo "Empty files:"
    find "$BASE_DIR" -type f -empty
    echo ""
    echo "Files larger than 10MB:"
    find "$BASE_DIR" -type f -size +10M
    echo ""
    echo "World-writable files (insecure):"
    find "$BASE_DIR" -type f -perm -0002
    echo ""
    echo "[3] SYSTEM RESOURCES & RUNNING PROCESSES"
    echo "------------------------------------------------------------"
    df -h
    echo ""
    free -m
    echo ""
    ps -aux | head -n 11
    echo ""
    echo "============================================================"
    echo "                  END OF SECURITY REPORT"
    echo "============================================================"
} > "$REPORT_FILE"
# 3. Archive the report for forensic evidence preservation
ARCHIVE_FILE="$ARCHIVE_DIR/audit_bundle_$TIMESTAMP.tar.gz"
tar -czvf "$ARCHIVE_FILE" -C "$REPORT_DIR" "security_report_$TIMESTAMP.txt" > /dev/null 2>&1
echo "Security audit complete!"
echo "Report saved to  : $REPORT_FILE"
echo "Archive saved to : $ARCHIVE_FILE"
