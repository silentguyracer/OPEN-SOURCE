#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Roll No: [Your Roll Number]
# Course: Open Source Software | VIT
# Description: Loops through key system directories and reports
#              permissions, ownership, and disk usage for each.
#              Also specifically checks Linux kernel-related paths.
# ============================================================

# --- List of standard system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/boot" "/lib/modules")

echo "================================================================"
echo "           DISK AND PERMISSION AUDITOR                          "
echo "================================================================"
echo ""
printf "%-20s %-25s %-10s\n" "DIRECTORY" "PERMISSIONS (type user group)" "SIZE"
echo "----------------------------------------------------------------"

# --- For loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permission string, owner user, and owner group using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get human-readable disk usage; suppress permission-denied errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # If du returns nothing (e.g., empty dir), show 0
        [ -z "$SIZE" ] && SIZE="0"

        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory does not exist on this system — inform the user
        printf "%-20s %-35s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""
echo "----------------------------------------------------------------"
echo "  LINUX KERNEL CONFIG DIRECTORY AUDIT"
echo "  (Kernel-specific paths relevant to the OSS audit)"
echo "----------------------------------------------------------------"
echo ""

# --- Array of kernel-related paths to inspect ---
KERNEL_PATHS=(
    "/boot"
    "/lib/modules"
    "/usr/src"
    "/proc/version"
    "/etc/sysctl.conf"
)

for KPATH in "${KERNEL_PATHS[@]}"; do
    if [ -e "$KPATH" ]; then
        # -e checks for existence of files OR directories
        KPERMS=$(ls -ld "$KPATH" | awk '{print $1, $3, $4}')
        if [ -d "$KPATH" ]; then
            KSIZE=$(du -sh "$KPATH" 2>/dev/null | cut -f1)
        else
            # For regular files, use du directly
            KSIZE=$(du -sh "$KPATH" 2>/dev/null | cut -f1)
        fi
        echo "  Path    : $KPATH"
        echo "  Perms   : $KPERMS"
        echo "  Size    : ${KSIZE:-N/A}"
        echo ""
    else
        echo "  Path    : $KPATH  [NOT FOUND]"
        echo ""
    fi
done

# --- Display the currently running kernel version for reference ---
echo "----------------------------------------------------------------"
echo "  RUNNING KERNEL  : $(uname -r)"
echo "  KERNEL MODULES  : $(find /lib/modules/$(uname -r) -name '*.ko*' 2>/dev/null | wc -l) module files"
echo "================================================================"
