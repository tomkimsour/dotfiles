#!/bin/bash
# Run the sunshine-virtual-display tests against a stubbed hyprctl.
# Usage: ./sunshine-virtual-display.test.sh

SCRIPT="$(cd "$(dirname "$0")/.." && pwd)/sunshine-virtual-display"
failures=0

setup() {
  WORK=$(mktemp -d)
  mkdir -p "$WORK/bin"
  cat >"$WORK/bin/hyprctl" <<'EOF'
#!/bin/bash
echo "$*" >>"$HYPRCTL_LOG"
default='[{"name":"eDP-1"}]'
if [[ "$*" == "monitors all -j" ]]; then
  echo "${HYPRCTL_MONITORS:-$default}"
fi
EOF
  chmod +x "$WORK/bin/hyprctl"
  export PATH="$WORK/bin:$PATH" HYPRCTL_LOG="$WORK/hyprctl.log"
  export SUNSHINE_CLIENT_WIDTH=2560 SUNSHINE_CLIENT_HEIGHT=1600 SUNSHINE_CLIENT_FPS=60
  unset SUNSHINE_VD_SCALE HYPRCTL_MONITORS
  : >"$HYPRCTL_LOG"
}

teardown() { rm -rf "$WORK"; }

check() {
  local name=$1; shift
  if "$@"; then echo "ok   $name"; else echo "FAIL $name"; failures=$((failures + 1)); fi
}

should_create_headless_output() {
  setup; "$SCRIPT" do
  grep -qx 'output create headless SUNSHINE' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_not_recreate_existing_output() {
  setup; HYPRCTL_MONITORS='[{"name":"eDP-1"},{"name":"SUNSHINE"}]' "$SCRIPT" do
  ! grep -q '^output create' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_set_mode_matching_client() {
  setup; "$SCRIPT" do
  grep -qF 'hl.monitor({ output = "SUNSHINE", mode = "2560x1600@60", position = "auto-right", scale = "1.6" })' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_use_scale_1_for_1080p_client() {
  setup; SUNSHINE_CLIENT_WIDTH=1920 SUNSHINE_CLIENT_HEIGHT=1080 "$SCRIPT" do
  grep -qF 'mode = "1920x1080@60", position = "auto-right", scale = "1" })' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_honor_scale_override() {
  setup; SUNSHINE_VD_SCALE=2 "$SCRIPT" do
  grep -qF 'scale = "2" })' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_focus_virtual_output() {
  setup; "$SCRIPT" do
  grep -qF 'hl.dispatch(hl.dsp.focus({ monitor = "SUNSHINE" }))' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_never_reload_or_disable_outputs() {
  setup; "$SCRIPT" do; "$SCRIPT" undo
  ! grep -qE '^reload|disabled' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_remove_output_on_undo() {
  setup; "$SCRIPT" undo
  grep -qx 'output remove SUNSHINE' "$HYPRCTL_LOG"
  local rc=$?; teardown; return $rc
}

should_reject_unknown_action() {
  setup; "$SCRIPT" bogus 2>/dev/null
  local rc=$?; teardown; [[ $rc -eq 2 ]]
}

check should_create_headless_output should_create_headless_output
check should_not_recreate_existing_output should_not_recreate_existing_output
check should_set_mode_matching_client should_set_mode_matching_client
check should_use_scale_1_for_1080p_client should_use_scale_1_for_1080p_client
check should_honor_scale_override should_honor_scale_override
check should_focus_virtual_output should_focus_virtual_output
check should_never_reload_or_disable_outputs should_never_reload_or_disable_outputs
check should_remove_output_on_undo should_remove_output_on_undo
check should_reject_unknown_action should_reject_unknown_action

exit $((failures > 0))
