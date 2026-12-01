check_args() {
  if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <file>" >&2
    return 1
  fi

  if [[ ! -f "$1" || ! -r "$1" ]]; then
    echo "Error: '$1' is not a readable file" >&2
    return 1
  fi

  echo "$1"
}

assert() {
  local script=$1 input=$2 expected=$3
  local result
  result=$("./$script.sh" "./$input")

  if [[ "$result" != "$expected" ]]; then
    echo "$script error: Expected $expected, got $result" >&2
    exit 1
  fi
}
