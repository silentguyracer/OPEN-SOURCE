#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Roll No: [Your Roll Number]
# Course: Open Source Software | VIT
# Description: Displays a welcome screen summarising the
#              Linux system identity and OSS audit context.
# ============================================================

# --- Student & Project Variables ---
STUDENT_NAME="[Your Name]"          # Replace with your actual name
ROLL_NO="[Your Roll Number]"        # Replace with your roll number
SOFTWARE_CHOICE="Linux Kernel"      # The OSS project being audited

# --- Gather System Information using command substitution ---
DISTRO=$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')
# Fallback if /etc/os-release is not available
[ -z "$DISTRO" ] && DISTRO=$(uname -s)

KERNEL=$(uname -r)                  # Kernel release string (e.g. 5.15.0-91-generic)
ARCH=$(uname -m)                    # CPU architecture (e.g. x86_64)
USER_NAME=$(whoami)                 # Currently logged-in user
HOME_DIR=$HOME                      # Home directory path of current user
UPTIME=$(uptime -p)                 # Human-readable uptime (e.g. "up 2 hours, 3 minutes")
CURRENT_DATE=$(date '+%A, %d %B %Y')       # Day, DD Month YYYY
CURRENT_TIME=$(date '+%H:%M:%S %Z')        # HH:MM:SS Timezone

# --- Determine the OS license (Linux kernel is GPL v2) ---
OS_LICENSE="GNU General Public License version 2 (GPL v2)"

# --- Display the System Identity Report ---
echo "================================================================"
echo "          OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT           "
echo "================================================================"
echo ""
echo "  Student  : $STUDENT_NAME  ($ROLL_NO)"
echo "  Software : $SOFTWARE_CHOICE"
echo ""
echo "----------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "----------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Architecture : $ARCH"
echo ""
echo "  Logged-in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo ""
echo "  System Uptime: $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE LICENSE"
echo "----------------------------------------------------------------"
echo "  This operating system's kernel is covered by:"
echo "  $OS_LICENSE"
echo ""
echo "  The GPL v2 guarantees four essential freedoms:"
echo "    [0] Freedom to run the program for any purpose"
echo "    [1] Freedom to study and modify the source code"
echo "    [2] Freedom to redistribute copies"
echo "    [3] Freedom to distribute modified versions"
echo ""
echo "================================================================"
echo "  Audit subject: $SOFTWARE_CHOICE"
echo "  'An operating system kernel built by a community, for the world.'"
echo "================================================================"
