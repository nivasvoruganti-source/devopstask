#  System Health Check Script

This project contains a Bash script called **`healthcheck.sh`** that performs a complete health check of your Linux system and logs the results to a file named **`healthlog.txt`**.

---

##  Features

The script automatically captures and logs:

-  **System Date and Time**
-  **System Uptime**
-  **CPU Load** (from `uptime`)
-  **Memory Usage** (via `free -m`)
-  **Disk Usage** (via `df -h`)
-  **Top 5 Memory-Consuming Processes**
-  **Service Status** (checks if `nginx` and `ssh` are running)
-  **Logs** all information to `healthlog.txt` with timestamps

---

##  Setup Instructions

###  Clone the Repository
```bash
git clone https://github.com/<your-username>/system-healthcheck.git
cd system-healthcheck
