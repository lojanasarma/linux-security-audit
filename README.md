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
```
## Screenshots
### 1. Project Setup & Sample Log Creation
<img width="1397" height="728" alt="01_project_setup_and_auth_log" src="https://github.com/user-attachments/assets/ff2801ef-151b-4b3a-aa33-d8948f223679" />

### 2. Threat Hunting (`grep`, `wc`, `awk`, `sort`)
<img width="1357" height="676" alt="02_grep_threat_hunting" src="https://github.com/user-attachments/assets/51918d51-89eb-4bb3-937d-8bd417d65a81" />
<img width="1905" height="502" alt="03_awk_ip_ranking_and_chmod" src="https://github.com/user-attachments/assets/8f485fcc-9d16-44ff-b33b-4add0b1ae48a" />

### 3. File, Permission & Process Auditing (`find`, `df`, `free`, `ps`)
<img width="1185" height="800" alt="04_find_audit_and_disk_usage" src="https://github.com/user-attachments/assets/fc348426-9bfc-4ca1-8933-b045d577ca4d" />
<img width="1892" height="427" alt="05_memory_and_process_snapshot" src="https://github.com/user-attachments/assets/a4b0ed0b-894e-422a-844b-a7281ff4313f" />

### 4. Automated Security Report & `.tar.gz` Archive
<img width="1917" height="965" alt="06_script_run_and_report_part1" src="https://github.com/user-attachments/assets/6897b42c-04f0-4267-aba9-ea0f9cc5472d" />
<img width="1917" height="978" alt="07_report_part2_system_audit" src="https://github.com/user-attachments/assets/d88c1542-3a6d-4e26-884d-c4f26b04dd97" />
<img width="1913" height="636" alt="08_report_part3_and_archive" src="https://github.com/user-attachments/assets/e28bcd89-e5eb-47cb-bdbe-721651da0f3b" />






