
# System Monitoring and Alerting Script

## Project Overview

This project is a Linux-based system monitoring tool developed
using Bash scripting.

It monitors important system resources such as disk usage,
memory consumption, and running processes.

The script generates warning messages when predefined
resource thresholds are crossed and records monitoring
results in a log file.

## Features

- Monitors disk usage.
- Monitors RAM usage.
- Alerts when disk usage exceeds the threshold.
- Alerts when memory usage exceeds the threshold.
- Displays the top 5 CPU-consuming processes.
- Displays the top 5 memory-consuming processes.
- Records monitoring results in a log file.
- Uses Linux commands and Bash scripting.

## Technologies Used

- Linux (Ubuntu)
- Bash Shell Scripting
- Git
- GitHub

## Project Structure

system-monitoring-script/
|
|-- system_monitor.sh
|-- README.md
|-- system_monitor.log

## Requirements

- Linux operating system
- Bash shell
- Git
- df, free, awk, ps, head, tee utilities

## Installation

Clone the repository:

    git clone https://github.com/rajmakwana1/system-monitoring-script.git

Navigate to the directory:

    cd system-monitoring-script

Give executable permission:

    chmod +x system_monitor.sh

## Usage

Execute the monitoring script:

    ./system_monitor.sh

View the generated log:

    cat system_monitor.log

## Monitoring Thresholds

| Resource | Threshold |
|----------|-----------|
| Disk Usage | 80% |
| Memory Usage | 80% |

Thresholds can be modified inside system_monitor.sh.

## Sample Output

    SYSTEM MONITORING REPORT

    Checking Disk Usage...
    Current Disk Usage: 45%
    OK: Disk usage is normal: 45%

    Checking Memory Usage...
    Current Memory Usage: 56%
    OK: Memory usage is normal: 56%

    Top 5 CPU Consuming Processes:
    PID COMMAND %CPU

    Top 5 Memory Consuming Processes:
    PID COMMAND %MEM

    MONITORING FINISHED

Note: Values shown above are illustrative.

## Logging

All monitoring messages are saved in:

    system_monitor.log

The log includes timestamps and resource status messages.

## Learning Outcomes

- Understanding Linux system monitoring.
- Learning Bash variables and functions.
- Using conditional statements.
- Understanding disk and memory utilization.
- Monitoring Linux processes.
- Automating operational tasks.
- Managing projects using Git and GitHub.

## Future Improvements

- Send email alerts.
- Automate monitoring using cron jobs.
- Monitor CPU utilization thresholds.
- Add configurable thresholds through command-line arguments.
- Generate periodic system health reports.

## Author

Raj Makwana
