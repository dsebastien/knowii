#!/bin/bash
# Applies the triage of the milestone 1.0 on GitHub. Usage: triage-apply.sh <part>...
# Parts: close | move-ui (decision 9 of the file) | move-parity (decision 10) | labels-create | labels-apply
R=knowii-oss/knowii
NEXT="NEXT: after the move"
D=2026-12-19
fail=0
run() { "$@" >/dev/null || { echo "FAILED: $*" >&2; fail=1; }; }

close_done() { run gh issue close "$1" -R $R --reason completed --comment "$2"; echo "closed #$1 (completed)"; }
close_dup() { run gh issue close "$1" -R $R --reason "not planned" --comment "$2"; run gh issue edit "$1" -R $R --add-label duplicate; echo "closed #$1 (duplicate)"; }
move() { run gh issue edit "$1" -R $R --milestone "$2"; run gh issue comment "$1" -R $R --body "Triage of the milestone 1.0 ($D): moved to \"$2\". $3"; echo "moved #$1 to $2"; }
label() { local l="$1"; shift; for n in "$@"; do run gh issue edit "$n" -R $R --add-label "$l"; done; echo "label $l: $*"; }

for part in "$@"; do case "$part" in
close)
  close_done 887 "Done in the production image: docker/production/php.ini sets expose_php = Off, and the Dockerfile copies it into the PHP configuration (#1490)."
  close_done 1388 "E1 to E3 are merged (#1667, #1684, #1694, #1697, #1708, #1720). E4 and E5 continue in #1482, E6 in #191, the later ideas in #1443 and #1413. The import of past events with their replay links moves to #1431."
  close_done 1392 "The in-app scope and slices 1 to 4b are merged. Each later slice has its own issue: #1393, #1479, #1480, #1481, #1482, #191, #1483, #115. The design is in documentation/design/notifications/."
  close_done 1523 "The review is done (#1617) and its ten must-fix issues are closed. The other findings continue in their own issues."
  close_dup 150 "Covered by #1394, which reports every kind of content, resources included."
  close_dup 841 "The page \"Notification settings\" exists (#1510, #1518). The email settings continue in #1393, the presets and the first choice in #191."
  close_dup 739 "Folded into #1558 (points 9 and 10 of its scope, the review before production). The two open items of this issue move there."
  run gh issue comment 1431 -R $R --body "Triage of the milestone 1.0 ($D): this issue also holds the import of the past events with their replay links (decision 15 of the events design), once the recordings are in a durable place. It came from #1388, which is closed."
  run gh issue comment 1558 -R $R --body "Triage of the milestone 1.0 ($D): the two open items of #739 (a minimum security baseline, the hardening of the server) are part of points 9 and 10 of the scope, for the review before production."
  ;;
move-ui)
  move 1590 "$NEXT" "Used by a few managers; its layout rule waits with the rule pages of #657."
  move 1591 "$NEXT" "Consistency of look; SaveStatus and Switch exist (#1635)."
  move 1596 "$NEXT" "A cosmetic sweep over many files; the spelling is decided (American)."
  move 1597 "$NEXT" "Graded COULD by the review."
  move 1600 "$NEXT" "A rule of the design system, for the rule pages of #657."
  move 1601 "$NEXT" "A rule of the design system, for the rule pages of #657."
  move 657 "$NEXT" "Slices 1 to 5 are merged. Only the rule pages (slice 4d) are left, and they wait on #1590, #1600 and #1601."
  ;;
move-parity)
  move 65 "$NEXT" "Indexing of public spaces is off by default, so a sitemap lists nothing at launch. It goes with #1400."
  move 148 "$NEXT" "Slice 1 (#1701) and hiding from the list (#1723) are merged. Slices 2 to 11 follow the launch."
  move 194 "$NEXT" "The about text belongs to the product website (#1629), which follows the launch."
  move 717 "$NEXT" "Part of notification slice 5 (#191)."
  move 1389 "$NEXT" "T1 (#1710) and tags on invitations (#1714, #1717) are merged. T2 to T4 follow the launch."
  move 1395 "$NEXT" "A manager can remove a member today. Suspension follows the launch."
  move 1400 "$NEXT" "The indexing switch is merged (#1502). Titles, Open Graph and canonical addresses matter once a community opens public spaces."
  move 1466 "$NEXT" "Point 1 is merged (#1723). The carry-over of the choice at the import moves into #1396. The rest follows the launch."
  move 1629 "$NEXT" "The website is not part of the launch (decision of 2026-11-18). The address texts are #1773, and the redirect of the root domain goes on the checklist of #1281."
  move 1423 "LATER" "Time zone (#1517, #1518) and headline (#1700) are merged. Only the language is left, and the product is English only. It goes with #100."
  move 1468 "LATER" "A small cost at the size of one community, in code that needs a careful review."
  run gh issue comment 1396 -R $R --body "Triage of the milestone 1.0 ($D): the scope also holds the carry-over of the choice \"Show me in the member list\" (point 3 of #1466)."
  run gh issue comment 1281 -R $R --body "Triage of the milestone 1.0 ($D): add to the checklist: the address texts of #1773 are merged; \`knowii.net\` and \`www.knowii.net\` redirect to \`app.knowii.net\` at launch (decision of 2026-11-18)."
  run gh issue edit 1772 -R $R --milestone "1.0"
  ;;
labels-create)
  run gh label create ready-for-agent -R $R --color 0e8a16 --description "Fully specified: a builder can take it without questions"
  run gh label create ready-for-human -R $R --color 1d76db --description "Needs a person: access to a server or an account, a design decision, private material"
  run gh label create needs-triage -R $R --color fbca04 --description "A maintainer needs to evaluate the issue"
  echo "labels created"
  ;;
labels-apply)
  label ready-for-agent 1182 1396 1479 1480 1482 1572 1573 1575 1577 1578 1579 1580 1581 1582 1583 1584 1585 1586 1587 1588 1589 1592 1593 1594 1595 1598 1599 1602
  label ready-for-human 123 710 1277 1281 1394 1398 1399 1421 1522 1558
  label "needs info" 1172 1393 1397 1431 1481
  ;;
*) echo "unknown part $part" >&2; fail=1;;
esac; done
exit $fail
