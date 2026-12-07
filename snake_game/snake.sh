#!/usr/bin/env bash
# Terminal snake game
W=30; H=15; x=(5 4 3); y=(5 5 5); dx=1; dy=0
fx=$((RANDOM%W)); fy=$((RANDOM%H)); score=0
trap 'stty echo; tput cnorm; clear' EXIT
stty -echo; tput civis; clear
while true; do
  read -rsn1 -t 0.15 k
  case $k in w) [ $dy -ne 1 ] && dx=0 dy=-1;; s) [ $dy -ne -1 ] && dx=0 dy=1;;
             a) [ $dx -ne 1 ] && dx=-1 dy=0;; d) [ $dx -ne -1 ] && dx=1 dy=0;; q) exit;; esac
  nx=$((x[0]+dx)); ny=$((y[0]+dy))
  ((nx<0||nx>=W||ny<0||ny>=H)) && { echo "Game over! Score: $score"; exit; }
  for i in "${!x[@]}"; do ((x[i]==nx&&y[i]==ny)) && { echo "Game over! Score: $score"; exit; }; done
  x=($nx "${x[@]}"); y=($ny "${y[@]}")
  if ((nx==fx&&ny==fy)); then ((score++)); fx=$((RANDOM%W)); fy=$((RANDOM%H))
  else unset 'x[-1]' 'y[-1]'; fi
  clear; echo "Score: $score"
  for ((r=0;r<H;r++)); do line=""
    for ((c=0;c<W;c++)); do ch="."
      ((c==fx&&r==fy)) && ch="*"
      for i in "${!x[@]}"; do ((x[i]==c&&y[i]==r)) && ch="O"; done
      line+=$ch; done; echo "$line"; done
done
