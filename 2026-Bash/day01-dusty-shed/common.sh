count_occurrences() {
  local file=$1
  local -n map=$2
  local line n
  while IFS= read -r line || [[ -n $line ]]; do
    n=$(( 10#$line ))
    map[$n]=$(( ${map[$n]:-0} + 1 ))
  done < "$file"
}

first3_by() {
  local -n _map=$1
  local cmp=$2
  local -n _best_v=$3
  local -a best_c=()
  local v c size i j

  _best_v=()
  for v in "${!_map[@]}"; do
    c=${_map[$v]}
    size=${#_best_v[@]}

    for (( i = 0; i < size; i++ )); do
      "$cmp" "$c" "$v" "${best_c[i]}" "${_best_v[i]}" && break
    done
    (( i >= 3 )) && continue

    for (( j = (size < 3 ? size : 2); j > i; j-- )); do
      best_c[j]=${best_c[j-1]}
      _best_v[j]=${_best_v[j-1]}
    done

    best_c[i]=$c
    _best_v[i]=$v
  done
}

print_result() {
  awk 'BEGIN { p = 1; for (i = 1; i < ARGC; i++) p *= ARGV[i]; print p }' "$@"
}
