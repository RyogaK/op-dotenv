# Usage: op_dotenv [<dotenv>] [--account <account>]
#
# Loads a ".env.op" file into the current environment, resolving
# 1Password secret references (op://) via `op run`.
#
op_dotenv() {
  local path=${1:-}
  local -a op_args=()

  shift 2>/dev/null || true
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --account) op_args+=(--account "$2"); shift 2 ;;
      *) shift ;;
    esac
  done

  if [[ -z $path ]]; then
    path=$PWD/.env.op
  elif [[ -d $path ]]; then
    path=$path/.env.op
  fi

  watch_file "$path"
  if ! [[ -f $path ]]; then
    log_error ".env.op at $path not found"
    return 1
  fi

  direnv_load op run --env-file "$path" --no-masking "${op_args[@]}" -- direnv dump
}

# Usage: op_dotenv_if_exists [<dotenv>] [--account <account>]
#
# Loads a ".env.op" file into the current environment, resolving
# 1Password secret references (op://) via `op run`, but only if it exists.
#
op_dotenv_if_exists() {
  local path=${1:-}
  local -a op_args=()

  shift 2>/dev/null || true
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --account) op_args+=(--account "$2"); shift 2 ;;
      *) shift ;;
    esac
  done

  if [[ -z $path ]]; then
    path=$PWD/.env.op
  elif [[ -d $path ]]; then
    path=$path/.env.op
  fi

  watch_file "$path"
  if ! [[ -f $path ]]; then
    return
  fi

  direnv_load op run --env-file "$path" --no-masking "${op_args[@]}" -- direnv dump
}
