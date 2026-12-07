#!/usr/bin/env bash
# Netcup VPS / Root Server Read-Only Quick Health Check Script
# Repo: https://github.com/Jean0222/netcup-promo-codes
# Guide: https://netcupzw.com/
# Safe & read-only: does NOT modify any system config.

set -u

sep() { printf '\n%s\n' "============================================================"; }

echo "Netcup VPS / Root Server Quick Health Check (Read-Only)"
echo "Date: $(date -u '+%Y-%m-%d %H:%M:%S UTC')"

sep
echo "[1] System & Virtualization"
if [ -r /etc/os-release ]; then
  . /etc/os-release
  echo "  OS             : ${PRETTY_NAME:-Unknown}"
fi
echo "  Kernel         : $(uname -r) ($(uname -m))"
if command -v systemd-detect-virt >/dev/null 2>&1; then
  echo "  Virtualization : $(systemd-detect-virt || echo none)"
fi
echo "  Uptime         : $(uptime -p 2>/dev/null || uptime)"

sep
echo "[2] CPU & Memory"
CPU_MODEL=$(awk -F: '/model name/{print $2; exit}' /proc/cpuinfo 2>/dev/null | sed 's/^[ \t]*//')
CPU_CORES=$(nproc 2>/dev/null || echo "N/A")
echo "  CPU Model      : ${CPU_MODEL:-Unknown}"
echo "  CPU Cores      : ${CPU_CORES}"
free -h 2>/dev/null | awk 'NR==1 || NR==2 || NR==3 {printf "  %s\n", $0}'

sep
echo "[3] Disk Usage & Quick Write Check (64MB temp file)"
df -h / | awk '{printf "  %s\n", $0}'
if command -v dd >/dev/null 2>&1; then
  TMP_FILE="/tmp/.netcup_io_test_$$"
  IO_OUT=$(dd if=/dev/zero of="$TMP_FILE" bs=1M count=64 conv=fdatasync 2>&1 | tail -n 1)
  rm -f "$TMP_FILE"
  echo "  64MB Write     : ${IO_OUT}"
fi

sep
echo "[4] Network, TCP BBR & Latency"
CC=$(sysctl -n net.ipv4.tcp_congestion_control 2>/dev/null || echo "N/A")
SYN_BL=$(sysctl -n net.ipv4.tcp_max_syn_backlog 2>/dev/null || echo "N/A")
echo "  TCP Congestion : ${CC} (recommended: bbr)"
echo "  SYN Backlog    : ${SYN_BL}"

if command -v curl >/dev/null 2>&1; then
  IPV4=$(curl -4 -sS --max-time 3 https://api.ipify.org 2>/dev/null || echo "N/A")
  IPV6=$(curl -6 -sS --max-time 3 https://api64.ipify.org 2>/dev/null || echo "N/A")
  echo "  Public IPv4    : ${IPV4}"
  echo "  Public IPv6    : ${IPV6}"
fi

if command -v ping >/dev/null 2>&1; then
  for target in "1.1.1.1|Cloudflare" "8.8.8.8|Google DNS" "46.38.225.230|Netcup DE"; do
    ip="${target%%|*}"
    label="${target##*|}"
    avg=$(ping -c 3 -W 2 "$ip" 2>/dev/null | awk -F'/' 'END{if(NF>=5) print $5 " ms"; else print "timeout"}')
    printf "  Ping %-12s (%s): %s\n" "$label" "$ip" "$avg"
  done
fi

sep
echo "[5] Basic Security Snapshot"
if command -v ufw >/dev/null 2>&1; then
  echo "  UFW Status     : $(ufw status 2>/dev/null | head -n 1 || echo 'check with sudo')"
else
  echo "  UFW Status     : not installed (consider Netcup SCP free firewall)"
fi
if [ -r /etc/ssh/sshd_config ]; then
  PW_AUTH=$(grep -iE '^[[:space:]]*PasswordAuthentication' /etc/ssh/sshd_config | tail -n 1 || echo "default (check sshd_config.d)")
  echo "  SSH PassAuth   : ${PW_AUTH}"
fi

sep
echo "Done! More Netcup guides, SCP tips & vouchers: https://netcupzw.com/"
