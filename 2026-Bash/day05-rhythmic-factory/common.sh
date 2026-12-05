read_buttons() {
  local file=$1
  local -n _buttons=$2
  local content

  _buttons=()
  content=$(<"$file")
  while [[ $content =~ \[([^]]*)\] ]]; do
    _buttons+=("${BASH_REMATCH[1]}")
    content=${content#*"${BASH_REMATCH[0]}"}
  done
}

press() {
  local value=$1 button=$2
  case $button in
    oct)        printf -v screen '%o' "$value" ;;
    bksp)       screen=$(( value / 10 )) ;;
    \*[0-9]*)   screen=$(( value * ${button#\*} )) ;;
    /[0-9]*)    screen=$(( value / ${button#/} )) ;;
    *-\>*)
                local from=${button%%->*} to=${button#*->}
                screen=${value//"$from"/"$to"}
                screen=$(( 10#$screen )) ;;
    [0-9]*)     screen=$(( value * 10 + button )) ;;
    *)          echo "Error: unknown button '[$button]'" >&2
                exit 1 ;;
  esac
}

sum() {
  local total=0 value
  for value in "$@"; do
    total=$(( total + value ))
  done
  echo "$total"
}
