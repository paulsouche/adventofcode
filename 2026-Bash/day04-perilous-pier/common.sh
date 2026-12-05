smallest_period() {
  local line=$1
  local n=${#line}
  local p i r c ok
  local -a chars=()

  for (( i = 0; i < n; i++ )); do
    chars[i]=${line:i:1}
  done

  for (( p = 1; p < n; p++ )); do
    local -a color=()
    ok=1
    for (( i = 0; i < n; i++ )); do
      c=${chars[i]}
      [[ $c == '?' ]] && continue
      r=$(( i % p ))
      if [[ -z ${color[r]:-} ]]; then
        color[r]=$c
      elif [[ ${color[r]} != "$c" ]]; then
        ok=0
        break
      fi
    done
    (( ok )) && break
    unset color
  done

  echo "$p"
}
