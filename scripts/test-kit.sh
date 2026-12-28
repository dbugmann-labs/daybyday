#!/usr/bin/env bash
# Builds the kit and runs every one of its tests. CI's `swift` job runs this on Linux and
# `swift-mac` runs it on a Mac.
#
# **Three runs at once, because two tests are nearly all of the time.** The days-away
# property tests take a minute or more each and hold the main actor throughout, so in one
# process they run one after the other with most of the suite waiting on them. SwiftPM locks
# a package while it tests it, so each of the two gets its own copy of the built package.
#
# **Nothing can fall between the three**: the last run skips exactly the two patterns the
# others select. A pattern that stops matching would select no test and still exit 0, so each
# of the two must also say it ran one.
set -uo pipefail
cd "$(dirname "$0")/../src/DayByDayKit" || exit 1

forward='everyActOnDaysAway.*DaysMovingForward'
any='everyActOnDaysAway.*DaysInAnyOrder'

swift --version
# No index store: nothing here reads one.
swift build --build-tests --disable-index-store || exit 1

copies=$(mktemp -d)
trap 'rm -rf "$copies"' EXIT
# On a Mac the copies are clones, which cost nothing.
if [ "$(uname)" = Darwin ]; then copy='cp -Rc'; else copy='cp -R'; fi
$copy . "$copies/forward" && $copy . "$copies/any" || exit 1

swift test --skip-build --package-path "$copies/forward" --filter "$forward" > "$copies/forward.log" 2>&1 &
forward_pid=$!
swift test --skip-build --package-path "$copies/any" --filter "$any" > "$copies/any.log" 2>&1 &
any_pid=$!

failed=0
swift test --skip-build --skip "$forward" --skip "$any" || failed=1
wait "$forward_pid" || failed=1
wait "$any_pid" || failed=1

for run in forward any; do
  echo "== days away, $run"
  cat "$copies/$run.log"
  if ! grep -q 'Test run with 1 test in' "$copies/$run.log"; then
    echo "::error::the $run run did not run exactly one test"
    failed=1
  fi
done
exit "$failed"
