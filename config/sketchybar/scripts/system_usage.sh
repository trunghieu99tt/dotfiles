#!/usr/bin/env bash

NCPU="$(sysctl -n hw.ncpu 2>/dev/null)"
case "$NCPU" in ''|*[!0-9]*|0) NCPU=1;; esac
CPU_PCT="$(ps -A -o %cpu 2>/dev/null | LC_ALL=C awk -v n="$NCPU" '{s += $1} END {if (n > 0) printf "%.0f", s / n}')"
CPU_PCT=${CPU_PCT:-0}

VM_STAT="$(vm_stat 2>/dev/null)"
PAGE_SIZE="$(printf '%s\n' "$VM_STAT" | head -n 1 | grep -oE '[0-9]+')"
[ -z "$PAGE_SIZE" ] && PAGE_SIZE=16384

get_pages() {
  local val
  val=$(printf '%s\n' "$VM_STAT" | grep -F "$1" | grep -oE '[0-9]+' | head -n 1)
  echo "${val:-0}"
}

PAGES_WIRED=$(get_pages "Pages wired down")
PAGES_COMPRESSED=$(get_pages "Pages occupied by compressor")
[ "$PAGES_COMPRESSED" -eq 0 ] && PAGES_COMPRESSED=$(get_pages "Pages used by compressor")
PAGES_PURGEABLE=$(get_pages "Pages purgeable")
PAGES_ANON=$(get_pages "Anonymous pages")

PAGEABLE=$(sysctl -n vm.page_pageable_internal_count 2>/dev/null | grep -oE '[0-9]+' | head -n 1)
[ -z "$PAGEABLE" ] && PAGEABLE="$PAGES_ANON"
APP_PAGES=$((PAGEABLE - PAGES_PURGEABLE))
[ "$APP_PAGES" -lt 0 ] && APP_PAGES=0

TOTAL_BYTES=$(sysctl -n hw.memsize 2>/dev/null | grep -oE '[0-9]+' | head -n 1)
TOTAL_BYTES=${TOTAL_BYTES:-0}
if [ "$TOTAL_BYTES" -eq 0 ]; then
  TOTAL_BYTES=$(( (PAGES_WIRED + PAGES_COMPRESSED + APP_PAGES) * PAGE_SIZE ))
fi

USED_PAGES=$((APP_PAGES + PAGES_WIRED + PAGES_COMPRESSED))
if [ "$TOTAL_BYTES" -gt 0 ]; then
  MEM_PCT=$((USED_PAGES * PAGE_SIZE * 100 / TOTAL_BYTES))
else
  MEM_PCT=0
fi

sketchybar --set "${NAME:-system_usage}" icon="󰻠" label="${CPU_PCT}% · 󰍛 ${MEM_PCT}%"
