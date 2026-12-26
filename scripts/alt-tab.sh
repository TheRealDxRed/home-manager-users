#!/usr/bin/env bash

# NOTE: most of the following code was shamelessly stolen from
#  https://github.com/offGustavo/hyprland-alt-tab/blob/main/alt-tab.sh
# big thanks to offGustavo for solving this problem in 3 different ways
#  when the entire Windows dev team can barely manage 1

STATE_DIR=/tmp/hypralttab-$(id -u)
TIME_FILE=$STATE_DIR/last_press
CURRENT_INDEX_FILE=$STATE_DIR/current_index
WINDOW_LIST_FILE=$STATE_DIR/window_list

COOLDOWN=0.6

mkdir -p $STATE_DIR

reverse=false

for arg in $@; do
  case $arg in
    --reverse) reverse=true ;;
  esac
done

get_window_class() {
  hyprctl -j clients | jq -r --arg addr $1 '.[] | select(.address == $addr) | .class'
}

get_window_workspace() {
  hyprctl -j clients | jq -r --arg addr $1 '.[] | select(.address == $addr) | .workspace.id'
}

get_windows_by_focus() {
  hyprctl -j clients | jq -r 'sort_by(-.focusHistoryID) | .[].address'
}

get_focused_window() {
  hyprctl -j activewindow | jq -r '.address'
}

window_exists() {
  [[ -n $1 ]] && hyprctl -j clients | jq -r '.[].address' | grep -q "^$1$"
}

validate_window_list() {
  local valid_windows=()

  echo "Windows to validate: $#" >&2

  for window in $@; do
    if window_exists $window; then
      valid_windows+=($window)
    else
      echo "Window $window no longer exists" >&2
    fi
  done

  printf '%s\n' ${valid_windows[@]}
}

current_focused=$(get_focused_window)

mapfile -t windows < <(get_windows_by_focus)
echo ${#windows[@]} >&2
mapfile -t windows < <(validate_window_list ${windows[@]})
echo ${#windows[@]} >&2

if [[ ${#windows[@]} -le 1 ]]; then
  echo "Not enough windows to switch" >&2
  exit 0
fi

current_time=$(date +%s.%N)
last_press=0
[[ -f $TIME_FILE ]] && last_press=$(<$TIME_FILE)

time_diff=$(echo "$current_time - $last_press" | bc -l 2>/dev/null || echo 1)

continuing_session=false
if (( $(echo "$time_diff <= $COOLDOWN" | bc -l 2>/dev/null || echo 0) )); then
  continuing_session=true
fi

current_index=-1
for i in ${!windows[@]}; do
  if [[ ${windows[$i]} == $current_focused ]]; then
    current_index=$i
    break
  fi
done

if [[ $current_index -eq -1 ]]; then
  current_index=0
fi

if [[ $continuing_session == true ]] && [[ -f $CURRENT_INDEX_FILE ]] && [[ -f $WINDOW_LIST_FILE ]]; then
  saved_index=$(<$CURRENT_INDEX_FILE)
  mapfile -t saved_windows < $WINDOW_LIST_FILE

  same_list=true
  if [[ ${#windows[@]} -ne ${#saved_windows[@]} ]]; then
    same_list=false
  else
    for i in ${!windows[@]}; do
      if [[ ${windows[$i]} != ${saved_windows[$i]} ]]; then
        same_list=false
        break
      fi
    done
  fi

  if [[ $same_list == true ]]; then
    if [[ $reverse == true ]]; then
      target_index=$(( (saved_index - 1 + ${#windows[@]}) % ${#windows[@]} ))
    else
      target_index=$(( (saved_index + 1) % ${#windows[@]} ))
    fi
  else
    if [[ $reverse == true ]]; then
      target_index=$(( (current_index - 1 + ${#windows[@]}) % ${#windows[@]} ))
    else
      target_index=$(( (current_index + 1) % ${#windows[@]} ))
    fi
  fi
else
  if [[ $reverse == true ]]; then
    target_index=$(( (current_index - 1 + ${#windows[@]}) % ${#windows[@]} ))
  else
    target_index=$(( (current_index + 1) % ${#windows[@]} ))
  fi
fi

echo $current_time >$TIME_FILE
echo $target_index >$CURRENT_INDEX_FILE
printf '%s\n' ${windows[@]} >$WINDOW_LIST_FILE

target_window=${windows[$target_index]}
if window_exists $target_window; then
  echo "Switching to window: $target_window (Class: $(get_window_class $target_window), Workspace: $(get_window_workspace $target_window))" >&2
  hyprctl dispatch "hl.dsp.focus({window='address:$target_window'})"
  hyprctl dispatch "hl.dsp.window.alter_zorder({mode='top'})"
fi

hyprctl dispatch 'function()hl.config({["decoration.dim_inactive"]=true})end' 2>/dev/null

[[ -f "$STATE_DIR/dim_timer" ]] && kill $(<"$STATE_DIR/dim_timer") 2>/dev/null || true

(
  sleep 0.6
  hyprctl dispatch 'function()hl.config({["decoration.dim_inactive"]=false})end' 2>/dev/null
) &
echo $! >"$STATE_DIR/dim_timer"
