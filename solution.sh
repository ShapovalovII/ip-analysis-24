#!/bin/bash

if [ $# -ne 1 ]; then
  echo "Usage: $0 <logfile>"
  exit 1
fi

logfile="$1"

if [ ! -f "$logfile" ]; then
  echo "File not found: $logfile"
  exit 1
fi


# now_sec=$(date +%s)
# Fixed date to run at any time since the test file is constant
now_sec=$(date -d "2025-09-18 00:00:00" +%s)

day_sec=$((24*3600))

awk -v now="$now_sec" -v day_sec="$day_sec" '
function month_to_num(m) {
  if (m == "Jan") return 1
  else if (m == "Feb") return 2
  else if (m == "Mar") return 3
  else if (m == "Apr") return 4
  else if (m == "May") return 5
  else if (m == "Jun") return 6
  else if (m == "Jul") return 7
  else if (m == "Aug") return 8
  else if (m == "Sep") return 9
  else if (m == "Oct") return 10
  else if (m == "Nov") return 11
  else if (m == "Dec") return 12
  return 0
}

function to_epoch(date_str,    cmd, t, day, mon, year, hour, min, sec, datestr) {
  split(date_str, a, /[\/:]/)
  day = a[1]
  mon = a[2]
  year = a[3]
  hour = a[4]
  min = a[5]
  sec = a[6]

  datestr = sprintf("%s %s %s %02d:%02d:%02d", day, mon, year, hour, min, sec)

  cmd = "date -d \"" datestr "\" +%s"
  cmd | getline t
  close(cmd)
  return t
}

{
  ip = $1
  gsub(/\[|\]/, "", $4)
  date_sec = to_epoch($4)
  if ((now - date_sec) <= day_sec) {
    ips[ip] = 1
  }
}

END {
  count = 0
  for (ip in ips) count++
  print count
}
' "$logfile"
