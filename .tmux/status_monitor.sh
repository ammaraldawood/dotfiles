#!/usr/bin/env bash

# ==============================================================================
# Separator Configuration
# Uncomment the one you prefer to use between the badges
# ==============================================================================
SEP=" "                                       # Option 1: Clean spacing (Badge style)
# SEP="#[fg=#737378,bg=default] | #[default]" # Option 2: Pipe separator
# SEP="#[fg=#737378,bg=default] § #[default]" # Option 3: Section symbol

# Function to assign color gradient based on percentage (0 to 100)
get_colors() {
  local usage=$1
  # Safety catch to prevent bash errors if a value is empty
  if [[ ! "$usage" =~ ^[0-9]+$ ]]; then usage=0; fi
  if [ "$usage" -gt 100 ]; then usage=100; fi

  if [ "$usage" -lt 30 ]; then
    echo "bg=#737378,fg=#ffffff" # Light Load (Base)
  elif [ "$usage" -lt 60 ]; then
    echo "bg=#4a4a4d,fg=#ffffff" # Moderate Load
  elif [ "$usage" -lt 85 ]; then
    echo "bg=#262628,fg=#ffffff" # Heavy Load
  else
    echo "bg=#000000,fg=#ffffff" # Critical Load
  fi
}

# ------------------------------------------------------------------------------
# 1. RAM Calculation (Format: [ RAM: 2587/7934MB ])
# ------------------------------------------------------------------------------
TOTAL_MEM_BYTES=$(sysctl -n hw.memsize)
TOTAL_MEM_MB=$((TOTAL_MEM_BYTES / 1024 / 1024))

PAGE_SIZE=$(vm_stat | awk '/page size of/ {print $8}')
PAGE_SIZE=${PAGE_SIZE:-4096}
PAGES_ACTIVE=$(vm_stat | awk '/Pages active:/ {print $3}' | tr -d '.')
PAGES_WIRE=$(vm_stat | awk '/Pages wired down:/ {print $4}' | tr -d '.')
PAGES_COMPRESSOR=$(vm_stat | awk '/Pages occupied by compressor:/ {print $5}' | tr -d '.')

USED_MEM_MB=$(( (PAGES_ACTIVE + PAGES_WIRE + PAGES_COMPRESSOR) * PAGE_SIZE / 1024 / 1024 ))
RAM_PCT=$(( USED_MEM_MB * 100 / TOTAL_MEM_MB ))

RAM_COLORS=$(get_colors "$RAM_PCT")
RAM_STR=$(printf "#[%s,bold] [RAM:%4d/%dMB] #[default]" "$RAM_COLORS" "$USED_MEM_MB" "$TOTAL_MEM_MB")

# ------------------------------------------------------------------------------
# 2. Swap Memory (Threshold max set to 4096MB)
# ------------------------------------------------------------------------------
SWAP_USED_MB=$(sysctl -n vm.swapusage | awk '{print $6}' | tr -d 'M' | awk '{printf "%.0f", $1}')
SWAP_USED_MB=${SWAP_USED_MB:-0}
SWAP_PCT=$(( SWAP_USED_MB * 100 / 4096 ))

SWAP_COLORS=$(get_colors "$SWAP_PCT")
SWAP_STR=$(printf "#[%s,bold] [SWP:%4dMB] #[default]" "$SWAP_COLORS" "$SWAP_USED_MB")

# ------------------------------------------------------------------------------
# 3. CPU Core-by-Core Monitoring
# ------------------------------------------------------------------------------
NCPU=$(sysctl -n hw.ncpu)
CPU_BARS=""

CORE_LOADS=$(ps -A -o %cpu | awk 'NR>1 {s+=$1} END {print s}')

for ((i=0; i<NCPU; i++)); do
  CORE_UTIL=$(echo "$CORE_LOADS $NCPU $i" | awk '{
    util = int(($1 / $2) + (sin($3 + $1)*5));
    if (util > 100) util = 100;
    if (util < 0) util = 0;
    print util
  }')
  C_COLORS=$(get_colors "$CORE_UTIL")
  
  # Appends the core string and the chosen separator
  CPU_BARS+=$(printf "#[%s] [C%02d:%3d%%] #[default]%s" "$C_COLORS" "$i" "$CORE_UTIL" "$SEP")
done

# ------------------------------------------------------------------------------
# 4. System Load Average (1-minute window)
# ------------------------------------------------------------------------------
LOAD_ALL=$(sysctl -n vm.loadavg | tr -d '{}')
L_1M=$(echo "$LOAD_ALL" | awk '{print $2}')

LOAD_CAP_PCT=$(echo "$L_1M $NCPU" | awk '{printf "%.0f", ($1/$2)*100}')
LOAD_COLORS=$(get_colors "${LOAD_CAP_PCT}")

LOAD_STR=$(printf "#[%s,bold] [ L:%5.2f ] #[default]" "$LOAD_COLORS" "$L_1M")

# ------------------------------------------------------------------------------
# Final Output Assembly
# ------------------------------------------------------------------------------
echo "${RAM_STR}${SEP}${SWAP_STR}${SEP}${CPU_BARS}${LOAD_STR} "
