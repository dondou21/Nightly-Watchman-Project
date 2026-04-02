
# Exercise: The Nightly Watchman

## 📌 Objective
The goal of this exercise is to practice Linux fundamentals, Bash scripting, and task automation by creating a system that monitors disk usage and logs it daily.

---

## 🧩 Tasks Completed

1. Installed Ubuntu using WSL2
2. Created a new user: `devops_junior`
3. Granted sudo privileges to the user
4. Created a directory structure for log management
5. Wrote a Bash script to monitor disk usage
6. Automated the script using a cron job

---

## ⚙️ Commands Used

### 👤 User Creation
```bash
sudo adduser devops_junior
sudo usermod -aG sudo devops_junior
````

### 📁 Directory Structure

```bash
mkdir -p log-system/{scripts,logs}
```

---

## 📜 Bash Script

### 📍 Location

```
log-system/scripts/disk_check.sh
```

### 🧠 Script Logic

* Generates a timestamp
* Captures disk usage using `df -h`
* Saves output in a log file

### 💻 Script Code

```bash
#!/bin/bash

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
output_file="$(dirname "$0")/../logs/disk_usage_$timestamp.txt"

df -h > $output_file
echo "Disk usage recorded at $timestamp" >> $output_file
```

---

## ▶️ Script Execution

```bash
chmod +x log-system/scripts/disk_check.sh
bash log-system/scripts/disk_check.sh
```

---

## ⏰ Cron Job Configuration

### 📍 Open crontab

```bash
crontab -e
```

### 🕔 Schedule (Every day at 5:00 PM)

```bash
0 17 * * * /home/devops_junior/Nightly-Watchman-Project/log-system/scripts/disk_check.sh
```

---

## 📊 Output

### 📁 Log Directory

```
log-system/logs/
```

### 📄 Example Output File

```
disk_usage_2026-04-02_17-00-00.txt
```

### 📋 Sample Content

```bash
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        50G   20G   28G  42% /
tmpfs           1.0G     0  1.0G   0% /dev/shm

Disk usage recorded at 2026-04-02_17-00-00
```
---

## 📁 Project Structure

```
Nightly-Watchman-Project/
└── log-system/
    ├── scripts/
    │   └── disk_check.sh
    └── logs/
```

