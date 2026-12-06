#!/bin/sh
# Initialize a process log or append a timestamped Markdown table entry.
set -eu

usage() {
  cat <<'EOF'
Usage:
  process_log.sh init --file PATH --task TITLE
  process_log.sh log --file PATH --decision TEXT --why TEXT --evidence TEXT --result TEXT
EOF
}

fail() {
  printf '%s\n' "process_log.sh: $*" >&2
  exit 1
}

command_name=${1:-}
if [ "$#" -gt 0 ]; then
  shift
fi
if [ "$command_name" = "-h" ] || [ "$command_name" = "--help" ]; then
  usage
  exit 0
fi

file=
task=
decision=
why=
evidence=
result=

while [ "$#" -gt 0 ]; do
  option=$1
  shift
  if [ "$option" = "-h" ] || [ "$option" = "--help" ]; then
    usage
    exit 0
  fi
  [ "$#" -gt 0 ] || fail "missing value for $option"
  value=$1
  shift

  case "$option" in
    --file) file=$value ;;
    --task) task=$value ;;
    --decision) decision=$value ;;
    --why) why=$value ;;
    --evidence) evidence=$value ;;
    --result) result=$value ;;
    -h|--help) usage; exit 0 ;;
    *) fail "unknown option: $option" ;;
  esac
done

[ -n "$file" ] || fail "--file is required"

case "$command_name" in
  init)
    [ -n "$task" ] || fail "--task is required"
    [ ! -e "$file" ] || fail "refusing to overwrite existing log: $file"

    parent=$(dirname "$file")
    mkdir -p "$parent"
    date_started=$(date -u '+%Y-%m-%d')
    {
      printf '# Process Log: %s\n\n' "$task"
      printf '%s\n' "- **Date started:** $date_started"
      printf '%s\n\n' '- **Status:** In progress'
      cat <<'EOF'
## Requirements and acceptance criteria

- <Summarize the clarified request and how completion will be judged.>

## Approach

- **Chosen approach:** <What will be implemented?>
- **Why this approach:** <Concise rationale tied to requirements and evidence.>
- **Alternatives and trade-offs:** <What else was considered, and why was it not chosen?>
- **Assumptions or constraints:** <List, or write "None".>

## TODO

- [ ] <Task>
- [ ] <Task>

## Final outcome

- **Implementation:** <Summary>
- **Validation:** <Commands or checks and their outcomes>
- **Remaining risks or follow-ups:** <List, or write "None".>

## Step log

| Timestamp (UTC) | Decision | Why | Evidence | Result |
| --- | --- | --- | --- | --- |
EOF
    } > "$file"
    printf 'Created process log: %s\n' "$file"
    ;;
  log)
    [ -f "$file" ] || fail "process log not found: $file"
    [ -n "$decision" ] || fail "--decision is required"
    [ -n "$why" ] || fail "--why is required"
    [ -n "$evidence" ] || fail "--evidence is required"
    [ -n "$result" ] || fail "--result is required"
    grep -q '^| ---' "$file" || fail "step-log table header not found in: $file"

    timestamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    escape_cell() {
      printf '%s' "$1" | tr '\n' ' ' | sed 's/|/\\|/g'
    }
    decision=$(escape_cell "$decision")
    why=$(escape_cell "$why")
    evidence=$(escape_cell "$evidence")
    result=$(escape_cell "$result")

    printf '| %s | %s | %s | %s | %s |\n' \
      "$timestamp" "$decision" "$why" "$evidence" "$result" >> "$file"
    printf 'Logged step in: %s\n' "$file"
    ;;
  -h|--help)
    usage
    ;;
  *)
    usage >&2
    fail "expected 'init' or 'log'"
    ;;
esac
