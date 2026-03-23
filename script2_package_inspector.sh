#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Roll No: [Your Roll Number]
# Course: Open Source Software | VIT
# Description: Checks if a FOSS package is installed, shows
#              its version and licence, and prints a philosophy
#              note based on the package name via a case statement.
# ============================================================

# --- The package to inspect (change as needed) ---
# On Ubuntu/Debian: linux-image-$(uname -r) represents the kernel package
# We default to checking for common CLI packages that represent our projects
PACKAGE=${1:-"linux-image-$(uname -r)"}   # Accept package name as argument or use kernel

echo "================================================================"
echo "           FOSS PACKAGE INSPECTOR                               "
echo "================================================================"
echo "  Inspecting package: $PACKAGE"
echo "----------------------------------------------------------------"

# --- Detect package manager and check if package is installed ---
# Try dpkg first (Debian/Ubuntu), then rpm (RHEL/Fedora/CentOS)

if command -v dpkg &>/dev/null; then
    # --- Debian/Ubuntu path ---
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "  Status  : INSTALLED (dpkg)"
        echo ""
        # Show version, architecture, and description using dpkg-query
        VERSION=$(dpkg-query -W -f='${Version}' "$PACKAGE" 2>/dev/null)
        ARCH=$(dpkg-query -W -f='${Architecture}' "$PACKAGE" 2>/dev/null)
        DESC=$(dpkg-query -W -f='${binary:Summary}' "$PACKAGE" 2>/dev/null)
        echo "  Version : $VERSION"
        echo "  Arch    : $ARCH"
        echo "  Summary : $DESC"
    else
        echo "  Status  : NOT INSTALLED via dpkg"
        echo "  Tip     : Install with: sudo apt-get install $PACKAGE"
    fi

elif command -v rpm &>/dev/null; then
    # --- RHEL/CentOS/Fedora path ---
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "  Status  : INSTALLED (rpm)"
        echo ""
        # Filter key fields from rpm -qi output
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary|Architecture'
    else
        echo "  Status  : NOT INSTALLED via rpm"
        echo "  Tip     : Install with: sudo dnf install $PACKAGE"
    fi

else
    # --- Fallback: check if binary exists anywhere in PATH ---
    echo "  No dpkg or rpm found. Checking PATH for binary..."
    if command -v "$PACKAGE" &>/dev/null; then
        echo "  Binary found at: $(which "$PACKAGE")"
    else
        echo "  Binary '$PACKAGE' not found in PATH either."
    fi
fi

echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "----------------------------------------------------------------"

# --- Case statement: print a philosophy note based on the package ---
# Strips version suffix to match base name (e.g. linux-image-5.15.0 -> linux*)
BASE_PKG=$(echo "$PACKAGE" | cut -d'-' -f1-2)

case "$BASE_PKG" in
    linux-image | linux-kernel | kernel)
        echo "  Linux Kernel: Born from a student's frustration with proprietary"
        echo "  Unix, it became the foundation every modern system runs on."
        echo "  GPL v2 ensures this foundation stays free — forever."
        ;;
    httpd | apache2)
        echo "  Apache HTTP Server: The open web server that proved community"
        echo "  collaboration could outperform any corporate product."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: A dual-license story — free for the community,"
        echo "  commercial for the enterprise. A lesson in sustainability."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's answer to corporate browser monopoly."
        echo "  It reminded the world that the web belongs to everyone."
        ;;
    vlc)
        echo "  VLC: Started by students who just wanted to watch video."
        echo "  Today it plays almost any format, on any platform, for free."
        ;;
    libreoffice | openoffice)
        echo "  LibreOffice: Born from a community fork when Oracle acquired"
        echo "  OpenOffice. Proof that communities can rescue their own tools."
        ;;
    python3 | python)
        echo "  Python: A language shaped entirely by its community."
        echo "  The PSF licence lets it be embedded in almost any product."
        ;;
    git)
        echo "  Git: Linus built this when a proprietary VCS failed him."
        echo "  GPL v2 ensures the tool that manages open source is itself open."
        ;;
    *)
        # Default message for unrecognised packages
        echo "  '$PACKAGE': Every open-source package carries a story of someone"
        echo "  choosing to share their work rather than lock it away."
        ;;
esac

echo ""
echo "================================================================"
