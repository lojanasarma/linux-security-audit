# Linux Security Audit & Brute-Force Log Analyzer
A lightweight **Blue Team / SOC** Bash script that automates Linux authentication log threat hunting, file permission auditing, system resource snapshots, and forensic report archiving.
## Features
- **Log Threat Hunting:** Uses `grep`, `awk`, `sort`, and `wc` to detect failed SSH login attempts, rank attacking IP addresses, and flag `ERROR`, `WARNING`, and `Timeout` events.
- **File & Permission Auditing:** Uses `find` to detect recently modified files (`-mtime -1`), empty files (`-empty`), large files (`-size +10M`), and insecure world-writable permissions (`-perm -0002`).
- **System & Process Snapshot:** Captures disk (`df -h`), RAM (`free -m`), and active process (`ps -aux`) snapshots.
- **Forensic Archiving:** Compresses reports into timestamped `.tar.gz` bundles using `tar -czvf`.
- **Automated Scheduling:** Scheduled to run daily via `cron`.
## How to Run
```bash
chmod 755 scripts/security_audit.sh
./scripts/security_audit.sh
cat reports/security_report_*.txt

