#!/usr/bin/env bash
# Human-in-the-loop reproduction loop.
# Copy this file to your OS temp dir, edit the steps below, and ask the USER
# to run it in their terminal (agent shells are usually non-interactive):
#
#   cp scripts/hitl-loop.template.sh "${TMPDIR:-/tmp}/hitl-loop.sh"
#   bash "${TMPDIR:-/tmp}/hitl-loop.sh" [output-file]
#
# Helpers:
#   step "<instruction>"                 -> show instruction, wait for Enter
#   capture VAR "<question>"             -> read a single-line answer into VAR
#   capture_multiline VAR "<question>"   -> read multi-line input (ends on END)
#
# Captured values are printed in a structured block at the end (and written to
# [output-file] with 0600 permissions if provided) so the agent can read them.
#
# Never `capture` secrets, tokens, or unredacted PII — leave signing in to the
# user as a `step`.

set -euo pipefail

if [[ ! -t 0 && -z "${HITL_NON_INTERACTIVE:-}" ]]; then
  printf 'Error: run this script interactively in a terminal (stdin is not a TTY).\n' >&2
  exit 1
fi

OUT_FILE="${1:-}"
CAPTURED_VARS=()

record_var() {
  local var="$1" val="$2" existing found=0
  if [[ ! "$var" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
    printf 'Error: invalid variable name: %s\n' "$var" >&2
    exit 1
  fi
  printf -v "$var" '%s' "$val"
  if [[ ${#CAPTURED_VARS[@]} -gt 0 ]]; then
    for existing in "${CAPTURED_VARS[@]}"; do
      if [[ "$existing" == "$var" ]]; then
        found=1
        break
      fi
    done
  fi
  if [[ $found -eq 0 ]]; then
    CAPTURED_VARS+=("$var")
  fi
}

step() {
  printf '\n>>> %s\n' "$1"
  IFS= read -r -p "    [Enter when done] " _ || true
}

capture() {
  local var="$1" question="$2" answer=""
  printf '\n>>> %s\n' "$question"
  IFS= read -r -p "    > " answer || true
  record_var "$var" "$answer"
}

capture_multiline() {
  local var="$1" question="$2" line="" buf="" first=1
  printf '\n>>> %s\n' "$question"
  printf '    (Paste one or more lines; enter END on its own line to finish)\n'
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ "$line" == "END" ]] && break
    if [[ $first -eq 1 ]]; then
      buf="$line"
      first=0
    else
      buf+=$'\n'"$line"
    fi
  done
  record_var "$var" "$buf"
}

emit_captured() {
  local var val
  printf -- '--- Captured ---\n'
  if [[ ${#CAPTURED_VARS[@]} -eq 0 ]]; then
    return
  fi
  for var in "${CAPTURED_VARS[@]}"; do
    val="${!var}"
    if [[ "$val" == *$'\n'* ]]; then
      printf '%s<<__HITL_END__\n%s\n__HITL_END__\n' "$var" "$val"
    else
      printf '%s=%s\n' "$var" "$val"
    fi
  done
}

# --- edit below ---------------------------------------------------------

step "Open the app at http://localhost:3000 and sign in."

capture ERRORED "Click the 'Export' button. Did it throw an error? (y/n)"

capture_multiline ERROR_MSG "Paste the error message / stack trace (or 'none'):"

# --- edit above ---------------------------------------------------------

SUMMARY="$(emit_captured)"
printf '\n%s\n' "$SUMMARY"

if [[ -n "$OUT_FILE" ]]; then
  (
    umask 077
    : > "$OUT_FILE"
    chmod 600 "$OUT_FILE"
    printf '%s\n' "$SUMMARY" > "$OUT_FILE"
  )
  printf '\nSaved captured output to %s\n' "$OUT_FILE"
fi
