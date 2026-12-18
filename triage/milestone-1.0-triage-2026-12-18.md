# Milestone 1.0: triage proposal (2026-12-18)

Repository: knowii-oss/knowii. Milestone "1.0" (68 open issues). Code read on `main` at `4cc57b41` (one commit behind `origin/main`, which adds #1767). Nothing was changed on GitHub or in a repository. This file is a proposal.

Method: the triage method of the owner's vault (`osk-dev-triage` with `osk-dev-shared`). No `Issue tracker` or `Triage labels` block exists in the repository, so the defaults apply: the GitHub issues of `knowii-oss/knowii` through `gh`, and the default label strings (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`, `bug`, `enhancement`). Where the method says to apply a label or to post a comment, this file says it instead.

## Summary

Counts per state (68 issues):

| State | Count | Issues |
|---|---|---|
| Done or folded: close now | 7 | #887, #1388, #1392, #1523 (completed); #150, #739, #841 (duplicates) |
| Not for 1.0: move | 18 | #65, #148, #194, #657, #717, #1389, #1395, #1400, #1423, #1466, #1468, #1590, #1591, #1596, #1597, #1600, #1601, #1629 |
| Ready to build | 27 | #1182 (repository part), #1396, #1482, #1558, and 23 issues of the UI review |
| Needs the owner (a decision or an action) | 6 | #710, #1172, #1277, #1393, #1397, #1431 |
| Needs a design first | 5 | #123, #1394, #1398, #1399, #1421 |
| Blocked by another issue | 5 | #1281, #1479, #1480, #1481, #1522 |

With the proposal, the milestone goes from 68 to 43 issues.

The five facts that matter most for the plan:

1. A large part of the milestone is already built. Events (E1 to E3), in-app notifications (slices 1 to 4b), the member directory (slice 1), hiding from the member list, member tags (T1), invitations with tags and access groups, the profile time zone and headline, and the component toolkit (slices 1 to 5) are on `main`. Four trackers can close, and six more issues keep only parity work that belongs to the milestone "NEXT: after the move".
2. The first deployment is blocked by the owner, not by code. The acceptance environment (#1172) has its repository steps merged (#1490) and six open points with recommended answers already written. Its start condition of 2026-11-16 (events, directory, tags, invitations done) is now met. #1522, the second security review (#1558) and the production deployment (#1281) all wait on it. Two Cloudflare actions (#710, #1277) can be done today.
3. The texts of the hosted instance still name `knowii.net` as the address of the application (`deploy/knowii.net/legal/terms.md`, `deploy/knowii.net/legal/security.md`, `SECURITY.md`, `documentation/api/environments/Production.bru`). The owner decided on 2026-11-18 that the application is `https://app.knowii.net` and that this must change before #1281. No issue tracks it: propose a small issue (see wave 7).
4. Email is the largest gate of features. The first notification email (#1393) waits on a counsel check of the legal basis, the owner's policy words and the plan of the mail provider (the free plan allows 3 000 mails a month, the estimate is 3 500, before the invitations of the move). Four other slices wait on #1393 (#1479, #1480, #1481, #1482 part E5).
5. The move has two gaps. The history import (#1431) waits on exports that nobody has asked for, and the old tool deletes the data about 90 days after its plan ends. And #1481 (the move) needs the weekly summary of #191, which is in the milestone NEXT: a conflict to settle (decision 4).

## Proposed order of work

Wave 0 is for the owner. The builder waves follow. Inside a wave, no two issues share a main file (the files named in the issue) and no issue waits on another. Line format: issue, short title, size, what it needs first, and whether a brief can be written from the issue as it is.

### Wave 0: the owner, now (no builder)

1. #1172 acceptance environment, L: confirm the six recommended answers and say "start" (decision 1). Brief: no (server, DNS and Cloudflare steps are the owner's).
2. #1393 email notifications: ask for the counsel check, approve the policy words, choose the mail plan (decisions 2 and 3). Brief: yes for the build once these are known.
3. #1431 history import: ask the support of the current community tool for the exports, and put the recordings of the old events in a durable place (decision 5). Brief: no.
4. #1397 redirects: choose edge rules or an application feature (decision 6). Brief: yes after the choice.
5. #1277 Cloudflare "Block AI bots", S: one switch in the dashboard. Brief: yes (owner checklist in the issue).
6. #710 email catch-all for knowii.net, S: fix the Cloudflare email routing rule. Brief: no (the issue has one sentence; the owner knows the setup).

### Wave 1

1. #1394 report content, design only, L: nothing. Brief: yes for the design (scope and comments are clear); the legal words wait for the owner.
2. #1421 locked spaces, design and ADR only, L: decision 7. Brief: yes for the design.
3. #1398 onboarding, design only, M: decision 13. Brief: yes for the design.
4. #1396 import of members, M: nothing (it builds on the merged CSV invitations of #1390). Add to its scope the carry-over of the "hidden from the member list" choice (#1466 point 3). Brief: yes, with a synthetic audience file; the real mapping file comes from the owner.
5. #1482 part E4 (event notifications in the app, reminders command), M: nothing (design approved). Brief: yes.
6. #1578 join and leave texts, S: nothing. Brief: yes.

### Wave 2

1. #123 search, design only, L: decision 8. Brief: yes for the design.
2. #1399 community home feed, design only, M: nothing. Brief: yes for the design.
3. #1182 backups, repository part (script, timer, alert, restore runbook), M: nothing; the R2 bucket and the secret come from the owner. Brief: yes.
4. #1558 the remaining fixes of the first security review, L: nothing. Brief: no (the details are private; a person with access to the private repository writes each brief).
5. #1577 confirmation dialogs, M: #1578 (same files). Brief: yes.
6. #1599 forced colors, S: nothing. Brief: yes.

### Wave 3

1. #1393 email notifications, slice 4c, L: wave 0 decisions for the merge; the build can start before. Brief: yes.
2. #1394 report content, build, L: its design approved, and the owner's legal words. Brief: yes after the design.
3. #1572 auth pages texts, S: #1577 (same files). Brief: yes.
4. #1592 lessons outline and resource rows, M: nothing. Brief: yes.
5. #1593 post list renders full bodies, S: nothing. Brief: yes.
6. #1582 chat on a phone, M: #1577 (same file). Brief: yes.

### Wave 4

1. #1579 space navigation lock and dot, S: nothing (owner decided). Brief: yes.
2. #1573 auth fields, aria-invalid and autocomplete, M: #1572 (same files). Brief: yes.
3. #1584 post page follow state and Reply, M: #1394 (same files). Brief: yes.
4. #1588 lists that show nothing on error, S: #1582 (same files). Brief: yes.
5. #1398 onboarding, build, M: its design approved. Brief: yes after the design.
6. #1479 important announcements by email, S: #1393. Brief: yes.

### Wave 5

1. #1421 locked spaces, build, L: its design and ADR approved, and #1579. Brief: yes after the design.
2. #1580 signed-in shell, M: #1579 (same files). Brief: yes.
3. #1585 post page focus and announcements, S: #1584 (same file). Brief: yes.
4. #1587 notifications duplicates and lines, M: #1393 and #1588 (same files). Brief: yes.
5. #1399 community home feed, build, M: its design, and #1398 (same page). Brief: yes after the design.
6. #1522 sign-in against the real provider, M: #1172 live, and a client registered by the owner. Brief: no (needs the provider and the acceptance host).

### Wave 6

1. #123 search, slice 1, L: its design, and #1580 (the header). Brief: yes after the design.
2. #1595 error toasts and message patterns, M: #1587 (same file). Brief: yes.
3. #1586 author names and identity, M: #1585 (same file). Brief: yes.
4. #1480 account messages and Care list, M: #1393 and #1394. Brief: yes.
5. #1575 next step for a new member and a new owner, M: #1398, #1399, #1421 and #1580 (same pages). Brief: yes.
6. #1431 history import, L: the exports (wave 0), and the owner's yes to keep it in 1.0. Brief: no until the exports are read.

### Wave 7

1. #1481 the move: invitation mail and carried choices, M: #1396, #1393, and decision 4. Brief: yes after decision 4.
2. #1581 writing fields, M: #1586 (same file). Brief: yes.
3. #1598 h1 on every page and a skip link, M: #1580 (same files). Brief: yes.
4. New issue (to create): the texts of the hosted instance name `https://app.knowii.net`, S: nothing. Brief: yes (files in fact 3 of the Summary). It can also go in any earlier wave: it shares no file with the others.

### Wave 8

1. #1594 false or internal screen texts, S: #1581 (same file). Brief: yes.
2. #1482 part E5 (event emails), M: #1393 and #1481 (same mail files). Brief: yes.
3. #1602 colors, points 2 and 4 only, S: nothing (owner accepted). Brief: yes.

### Wave 9

1. #1589 empty states, S: #1594 and #1598 (same files). Brief: yes.

### Wave 10

1. #1583 what is new for a returning member, M: #1589 (same files), and decision 12 for point 3. Brief: yes.

### Wave 11

1. #1602 icons, points 1 and 3 (one icon set, a Badge), M: alone, because it touches about 90 files. Brief: yes.
2. #1558 second deep review, before production, L: all features of 1.0 merged. Read only, so it shares no file. Brief: no (private).

### Wave 12

1. #1182 backups, server part: the owner's R2 bucket, the timer on the server, a tested restore. Brief: no (server).
2. #1281 production deployment, L: #1172, #1182, #1522, #1558, #710, #1277, and the address texts. Add to its checklist: `knowii.net` and `www.knowii.net` redirect to `app.knowii.net` at launch (decision of 2026-11-18), and the edge redirects of decision 6. Brief: no (server).

Note on the tail: the comment section of the post page is shared by ten issues (#1394, #1577, #1578, #1581, #1583, #1584, #1585, #1586, #1589, #1594), so they cannot run at the same time. Waves 9 and 10 hold one issue each for that reason. One builder can take that chain in order to save the waits.

## Close now

The proposed closing comment of each issue is the line after "Comment".

1. #887 Disable expose_php. Proof: `docker/production/php.ini` line 4 sets `expose_php = Off`, and the `Dockerfile` (line 98) copies it into the PHP configuration of the production image (#1490). The Caddy configuration also hides the server name. Comment: "Done in the production image: docker/production/php.ini sets expose_php = Off (Dockerfile line 98)."
2. #1388 Events. Proof: slices E1a (#1667), E1b (#1684), E2a (#1694), E2b (#1697), E2c (#1708) and E3 (#1720) are merged; ADR 0053. What is left has its own issue: E4 and E5 in #1482, E6 with #191, the calendar feed, series and paid events in #1443 and #1413. One item has no issue: the script that imports the past events with their replay links (decision 15 of the design), after the owner puts the recordings in a durable place. Put it in #1431. Comment: "E1 to E3 are merged. E4 and E5 continue in #1482, E6 in #191, the later ideas in #1443 and #1413. The import of past events moves to #1431."
3. #1392 In-app notifications. Proof: slice 1 (#1488, #1494), slice 2 (#1503, #1510, #1519), slice 3 (#1517, #1518), slice 4a (#1677, closes #1477) and slice 4b (#1732, closes #1478) are merged. The final design is in `documentation/design/notifications/design.md`. Each open slice has its own issue: #1393, #1479, #1480, #1481, #1482, #191, #1483, #115. Comment: "The in-app scope and slices 1 to 4b are merged. Each later slice has its own issue (list above); the design is in documentation/design/notifications/."
4. #1523 UI, design and UX review. Proof: the report is merged (#1617, `documentation/reviews/2026-11-17-ui-review/report.md`). All ten "must fix before launch" issues are closed (#1561 to #1570, among them #1562 and #1568 through #1649). Owner decisions 1 to 11 are taken. The "should fix" findings live in their own issues. Comment: "The review is done and its must-fix issues are closed. The other findings continue in their own issues."
5. #150 Allow users to report resources. Duplicate of #1394 (point 1 lists resources). The owner wrote on 2026-11-15: "Close this issue with it." Comment: "Covered by #1394, which reports every kind of content, resources included."
6. #841 Notification preferences. Folded: the page "Notification settings" exists (`/user/notifications`, #1510, #1518). The email settings are point 8 of #1393. The presets and the first choice come with slice 5 (#191). Comment: "The page exists. The email settings continue in #1393, the presets and the first choice in #191."
7. #739 Increase security of knowii.net. The firewall item is done (comment of 2024-10-06). The two open items (a minimum security baseline and server hardening) are the run time and production configuration of #1558 (scope points 9 and 10), planned for the review before production. Comment: "Folded into #1558 (points 9 and 10, the review before production). The two links of this issue move there."

## Decisions for the owner

1. #1172: start the acceptance environment now? Options: (a) confirm the six recommended answers of 2026-11-16 (host `staging.knowii.net`; the server pulls the image itself; only the owner passes the access check; `PUBLISH_IMAGE` set on the day of the first deployment; test keys for the outside services; the sign-in client after the provider change) and start; (b) wait. Recommended: (a). Its start condition is met, and #1522, the second security review and #1281 wait on it.
2. #1393: the legal basis of each kind of notification email. Options: (a) ask counsel now and build in parallel, with the merge after the answer; (b) build only after the answer. Recommended: (a). It is the only gate of slice 4c that a builder cannot remove, and four issues wait behind it.
3. #1393 and #1396: the plan of the mail provider. Options: (a) stay on the free plan (3 000 mails a month); (b) take a paid plan before the move. Recommended: (b). The estimate (3 500 a month) already passes the limit, and the move invites several thousand people on top.
4. #1481 and #191: the move expects a weekly summary that is in NEXT. Options: (a) bring #191 into 1.0; (b) keep #191 in NEXT, and start every moved member without a known choice at "Only what is for me" until the summary exists. Recommended: (b). It keeps 1.0 to one kind of notification email, and the summary can come later with an announcement.
5. #1431: does the history move? Options: (a) ask for the exports of posts, comments and events and the chat history now, and decide in or out of 1.0 when the files are read; (b) launch fresh and import the history after the launch; (c) no history. Recommended: (a). The file shape decides the size, and the old tool deletes the data about 90 days after the plan ends.
6. #1397: redirects of the old addresses. Options: (a) a list of rules at the Cloudflare edge for the move, and the application feature in LATER; (b) the application feature of the issue (rules per community, manager screens, CSV import). Recommended: (a). The old addresses are on `www.knowii.net`, which no longer reaches the application, and edge rules keep values of one instance out of the code.
7. #1421: locked spaces in 1.0? Options: (a) a reduced scope in 1.0 (points 1, 2 and 5: the lock in the navigation, the lock screen with ways in, the tests), with the course outline and the visitor variant later; (b) the full scope; (c) launch with the paid spaces hidden. Recommended: (a). Half the live spaces are paid, and the lock screen is how members find the offers today.
8. #123: how much search for 1.0? Options: (a) slice 1: one search page over posts, comments, pages and lessons, and members, with PostgreSQL full-text search and the access rules; the quick search dialog, the filters and the chat search later; (b) the full scope of the comments. Recommended: (a). It covers the main need, and the full scope is several large pull requests.
9. The UI review issues: which ones block the launch? Options: (a) keep the 23 issues of the waves, and move #1590, #1591, #1596, #1597, #1600, #1601 and #657 slice 4d to NEXT; (b) keep all 29. Recommended: (a). The moved ones are consistency of look (type scale, button rules, settings layout, text style), not broken paths or accessibility failures of the main paths.
10. Parity features to NEXT: #148 slices 2 to 11, #1389 T2 to T4, #1466 points 2 to 5, #1395, #1400 with #65, #717, #194 with #1629. Options: (a) move them; (b) keep them in 1.0. Recommended: (a). The needs of the move are on `main` (directory, hiding, tags, invitations), and NEXT exists for what the old tool had beyond the launch.
11. #1558: turn on private vulnerability reporting of the repository before the launch? Options: (a) yes; (b) no, email only. Recommended: (a). The security policy asks reporters for private reports, and the issue says the setting is off today.
12. #1583 point 3: mark new comments in a long thread. Options: (a) store the last visit per post and member (new personal data, a new line in the privacy policy); (b) use the last visit of the space that exists (ADR 0048). Recommended: (b) for 1.0. It needs no new personal data and no new policy words.
13. #1398: the scope of onboarding for 1.0. Options: (a) the full scope (welcome message, welcome email, checklist, invitation text); (b) default access groups for new members, the landing space, and the "Getting started" card of the UI review. Recommended: (b). In the live community the welcome message, the welcome email and the checklist are switched off, so (b) is what members use today.

## Not for 1.0

| Issue | Reason | Move to |
|---|---|---|
| #65 Sitemap | Indexing of public spaces is off by default, so the sitemap would be empty at launch. Goes with #1400. | NEXT: after the move |
| #148 Member directory | Slice 1 (#1701) and hiding (#1723) are merged. Slices 2 to 11 (filters, grid, cards, member space type) are parity. | NEXT: after the move |
| #194 About page | The about text belongs to the product website (#1629), which follows the launch. | NEXT: after the move |
| #657 Component toolkit | Only slice 4d (rule pages) is left, and it waits on #1590, #1600 and #1601. | NEXT: after the move |
| #717 Welcome mail | Part of notification slice 5 (#191, already in NEXT). The live community has its welcome email off. | NEXT: after the move |
| #1389 Member tags | T1 and tags on invitations are merged. T2 (tags next to the author), T3 (bulk tagging, filter) and T4 (directory filter) are parity. | NEXT: after the move |
| #1395 Deactivate a member | A manager can remove a member today. Suspension is parity with the old tool. | NEXT: after the move |
| #1400 Search engine tags | The indexing switch is merged (#1502). Titles, Open Graph and canonical addresses matter once a community opens public spaces. | NEXT: after the move |
| #1423 Profile language | Time zone and headline are merged. Only the language is left, and the product is English only. Goes with #100. | LATER |
| #1466 Member privacy settings | Point 1 (hide from the list) is merged (#1723). The carry-over of the choice at the import moves into #1396. The rest is parity. | NEXT: after the move |
| #1468 Navigation query per space | A small cost at the size of one community, in security code that needs a careful review. | LATER |
| #1590 Community settings page | Used by a few managers. The layout rule waits with #657 slice 4d. | NEXT: after the move |
| #1591 Forms save in four ways | Consistency of look. `SaveStatus` and `Switch` exist (#1635). | NEXT: after the move |
| #1596 Text style drift | A cosmetic sweep over many files. The spelling is decided (American). | NEXT: after the move |
| #1597 Accessibility small items | Graded COULD by the review. | NEXT: after the move |
| #1600 Buttons built by hand | A design-system rule for slice 4d of #657. | NEXT: after the move |
| #1601 Type and widths | A design-system rule for slice 4d of #657. | NEXT: after the move |
| #1629 Product website | The owner decided on 2026-11-18 that the website is not part of the launch. Move the address texts and the root-domain redirect into #1281 (see the Summary, fact 3). | NEXT: after the move |

## Table

| # | Title | Labels now | Proposed state label | Size | Depends on | Note |
|---|---|---|---|---|---|---|
| #65 | Sitemap | enhancement, tech, P2, MUST | needs-triage (missing) | S | #1400 | Move to NEXT. Indexing is off by default, so a sitemap lists nothing at launch. |
| #123 | Full-text search | enhancement, tech, component:search, SHOULD, P3 | ready-for-human (missing) | L | design | No search built. Write the design, then build slice 1 only (decision 8). |
| #148 | Member directory | enhancement, P1, social, component:community, MUST | needs-triage (missing) | L (rest) | #1389, #1451 | Slice 1 (#1701) and hiding (#1723) merged. Slices 2 to 11 go to NEXT. |
| #150 | Report resources | enhancement, security, quality_assurance, component:resources, MUST, P3 | duplicate (close) | - | #1394 | Owner wrote: close with #1394. Reports of resources are in #1394 point 1. |
| #194 | About page | P2, component:about, MUST | needs-triage (missing) | S | #1629 | Belongs to the product website, which follows the launch (decision of 2026-11-18). |
| #657 | Component toolkit | testing, tech, ui, P2, a11y, SHOULD, code_quality | needs-triage (missing) | S (rest) | #1590, #1600, #1601 | Slices 1 to 5 merged. Only slice 4d (rule pages) is left: move with its three issues. |
| #710 | Email catch-all for knowii.net | bug, P1, component:infrastructure, component:email, MUST, config, environment:production | ready-for-human (missing) | S | owner (Cloudflare) | Owner action. Needed before launch: contact and security addresses must reach a mailbox. |
| #717 | Welcome mail after verification | P2, ux, component:email, marketing, SHOULD | needs-triage (missing) | S | #191 | Part of notification slice 5 (#191, in NEXT). The live community has its welcome email off. |
| #739 | Increase security of knowii.net | security, tech, P1, component:infrastructure, MUST | duplicate (close) | - | #1558 | Firewall done. The rest is server hardening: scope points 9 and 10 of #1558. |
| #841 | Notification preferences | ux, MUST, P3, component:user_accounts, component:notifications | duplicate (close) | - | #1393, #191 | Settings page exists (#1510, #1518). Email settings are #1393 point 8; presets are #191. |
| #887 | Disable expose_php | security, P2, MUST | close (completed) | - | - | Done: docker/production/php.ini sets expose_php = Off; the Dockerfile copies it. |
| #1172 | Acceptance environment | enhancement, P1, component:infrastructure, MUST | needs-info (missing; repo has `needs info`) | L | owner: 6 open points | Repo steps A to C merged (#1490). Start condition met. Waits for the owner's yes. |
| #1182 | Database backups with tested restores | enhancement, component:infrastructure, component:database | ready-for-agent (missing) | M | owner: R2 bucket, secret | Only a manual pg_dump note exists. Repo part (script, timer, runbook) can start now. |
| #1277 | Cloudflare Block AI bots | (none) | ready-for-human (missing) | S | owner (Cloudflare) | One dashboard switch by the owner, then a check of the welcome page. |
| #1281 | Production deployment | (none) | ready-for-human (missing) | L | #1172, #1182, #1522, #1558, #710, #1277 | Last step. Add the address texts and the root-domain redirect to its checklist. |
| #1388 | Events | enhancement, P1, component:community, MUST | close (completed) | - | - | E1 to E3 merged. E4 and E5 are #1482, E6 is #191, the rest is #1443 and #1413. |
| #1389 | Member tags | enhancement, P2, component:tags, SHOULD | needs-triage (missing) | M (rest) | - | T1 (#1710) and tags on invitations (#1714, #1717) merged. T2 to T4 go to NEXT. |
| #1392 | In-app notifications | enhancement, P1, ux, MUST | close (completed) | - | - | Slices 1 to 4b merged. Each later slice has its own issue. Design is in the repository. |
| #1393 | Email notifications (slice 4c) | enhancement, P1, component:email, MUST | needs-info (missing; repo has `needs info`) | L | owner: counsel, words, mail plan | Build can start; the merge waits for the counsel check and the policy words. |
| #1394 | Report content, moderation queue | enhancement, P1, component:moderation, MUST | ready-for-human (missing) | L | design; owner: legal words | Nothing built. Legal duty (statement of reasons). Design first, then build. |
| #1395 | Deactivate a member | enhancement, P2, component:moderation, SHOULD | needs-triage (missing) | M | #1394 | Remove exists. Suspension is parity with the old tool: NEXT. |
| #1396 | Import members, invitations, tags | enhancement, P1, component:import, MUST | ready-for-agent (missing) | M | #1390 (merged) | CSV invitations exist. Left: converter with mapping, hidden flag, report, runbook. |
| #1397 | Redirects from old addresses | enhancement, P2, component:community, SHOULD | needs-info (missing; repo has `needs info`) | S (edge) / M (app) | owner: decision 6 | Edge rules or an app feature. Recommended: edge rules for the move. |
| #1398 | Onboarding of new members | enhancement, P2, onboarding, SHOULD | ready-for-human (missing) | M | design; decision 13 | Not built. Reduced scope: default access groups, landing space, getting-started card. |
| #1399 | Community home feed | enhancement, P2, component:community, SHOULD | ready-for-human (missing) | M | design; #1398 | Not built. Design first; it shares the community home with #1398 and #1575. |
| #1400 | Search engine tags, Open Graph | enhancement, tech, P2, SHOULD | needs-triage (missing) | M | - | Indexing switch exists (#1502). Rest is for public spaces: NEXT. |
| #1421 | Locked spaces with a lock screen | enhancement, P2, component:community, SHOULD | ready-for-human (missing) | L | design + ADR; #1579; decision 7 | Changes ADR 0025. Half the live spaces are paid: the upgrade path. |
| #1423 | Profile language | enhancement, component:user_profiles, SHOULD, P3 | needs-triage (missing) | S | #100 | Time zone (#1517, #1518) and headline (#1700) merged. Only the language is left: LATER. |
| #1431 | Import API for the history | enhancement, P2, component:import, SHOULD | needs-info (missing; repo has `needs info`) | L | owner: exports | Nobody asked for the exports yet. Old data goes about 90 days after the plan ends. |
| #1466 | Member privacy settings | enhancement, security, legal, P1, component:user_profiles, SHOULD | needs-triage (missing) | M (rest) | - | Point 1 merged (#1723). Carry-over of the choice goes to #1396. Rest: NEXT. |
| #1468 | Navigation query per restricted space | tech, performance, P3 | needs-triage (missing) | S | - | Still one role query per space. Small cost at one community: LATER. |
| #1479 | Important announcements by email | enhancement | ready-for-agent (missing) | S | #1393 | Fully specified by the design. Starts after #1393. |
| #1480 | Account messages and Care list | enhancement | ready-for-agent (missing) | M | #1393, #1394 | Fully specified. The report results need #1394. |
| #1481 | The move: invitation mail, carried choices | enhancement | needs-info (missing; repo has `needs info`) | M | #1396, #1393; decision 4 | Point 3 needs #191, which is in NEXT: a milestone conflict. |
| #1482 | Event notifications (E4, E5) | enhancement | ready-for-agent (missing) | M | E5: #1393 | E4 (in the app, reminders) can start now; E5 (emails) after #1393. |
| #1522 | Real sign-in provider test | security, quality_assurance, P1, MUST | ready-for-human (missing) | M | #1172; owner: client | Provider change is live. Waits for acceptance and a registered client. |
| #1523 | UI, design and UX review | quality_assurance, P1, ui, ux, a11y, SHOULD | close (completed) | - | - | Review done (#1617). All ten must-fix issues closed. Findings live in their own issues. |
| #1558 | Deep security reviews | security, P1, MUST | ready-for-human (missing) | L | #1281 (second review) | First review done; fixes go on. Second review before production. Keep open. |
| #1572 | Auth pages: framework messages | ux, SHOULD | ready-for-agent (missing) | S | #1577 (same files) | Still there: no lang/en texts, old long sentences. Brief can be written as is. |
| #1573 | Auth fields: aria-invalid, autocomplete | a11y, SHOULD | ready-for-agent (missing) | M | #1572 (same files) | Still there. Adds a FormField building block with a story. |
| #1575 | No next step for new member or owner | ux, SHOULD | ready-for-agent (missing) | M | #1398, #1399 | Still there. Shares the dashboard and the community home with #1398 and #1399. |
| #1577 | Confirmation dialogs | ux, SHOULD | ready-for-agent (missing) | M | #1578 (same files) | "Go ahead!" still in seven files. Adds a ConfirmDialog building block. |
| #1578 | Join and leave texts | ux, SHOULD | ready-for-agent (missing) | S | - | Still there. Small text and component changes. |
| #1579 | Space navigation lock and dot | ux, SHOULD | ready-for-agent (missing) | S | - | Owner decided (a) with (c). Lands before #1421, which reuses the lock. |
| #1580 | Signed-in shell | a11y, SHOULD | ready-for-agent (missing) | M | #1579 (same files) | Owner accepted all four points. Before and after pictures in the pull request. |
| #1581 | Writing fields | a11y, SHOULD | ready-for-agent (missing) | M | #1586 (same file) | Field still in a monospace font. Brief can be written as is. |
| #1582 | Chat on a phone | a11y, SHOULD | ready-for-agent (missing) | M | #1577 (same file) | Still a 70vh box. Main path. Check on a real phone. |
| #1583 | Returning member sees nothing new | ux, SHOULD | ready-for-agent (missing) | M | #1589 (same files); decision 12 | Points 1 and 2 ready. Point 3 adds personal data unless it uses the space visit. |
| #1584 | Post page follow state and Reply | ux, SHOULD | ready-for-agent (missing) | M | - | Still there. Adds ContentActions. |
| #1585 | Post page focus and announcements | a11y, SHOULD | ready-for-agent (missing) | S | #1584 (same file) | Still there. WCAG A and AA. |
| #1586 | Author names not linked | ux, SHOULD | ready-for-agent (missing) | M | #1585 (same file) | Still there. Adds MemberIdentity. T2 tags next to the author (#1389) reuse it. |
| #1587 | Notifications duplicates and lines | ux, SHOULD | ready-for-agent (missing) | M | #1588 (same file) | Still there ("is out", no settings link). |
| #1588 | Lists show nothing on error | ux, SHOULD | ready-for-agent (missing) | S | #1582 (same files) | Catch up card still renders nothing on error. Skeleton exists now (#1687). |
| #1589 | Empty states | ux, SHOULD | ready-for-agent (missing) | S | #1594 (same files) | Still there. Small text changes and an inline EmptyState size. |
| #1590 | Community settings page | ux, SHOULD | needs-triage (missing) | M | - | Managers only, few people. Layout rule waits with #657 slice 4d: NEXT. |
| #1591 | Forms save in four ways | ux, SHOULD | needs-triage (missing) | M | #657 | Consistency of look. SaveStatus exists (#1635). NEXT. |
| #1592 | Lessons outline, resource rows | ux, SHOULD | ready-for-agent (missing) | M | - | "Curated" texts and emoji rows still there. Courses are used by the community. |
| #1593 | Post list renders full bodies | a11y, SHOULD | ready-for-agent (missing) | S | - | Still full body_html with line-clamp. WCAG A. One component and a server excerpt. |
| #1594 | False or internal screen texts | ux, SHOULD | ready-for-agent (missing) | S | #1581 (same file) | Still there. Owner chose "Save a copy of the page". |
| #1595 | Error toasts show server texts | ux, SHOULD | ready-for-agent (missing) | M | - | Still there ("successfully" in six files). Touches the API client. |
| #1596 | Text style drift | ux, SHOULD | needs-triage (missing) | M | - | Cosmetic sweep over many files. American spelling decided. NEXT. |
| #1597 | Accessibility small items | a11y, COULD | needs-triage (missing) | S | - | Graded COULD by the review. NEXT. |
| #1598 | No h1 and no skip link | a11y, SHOULD | ready-for-agent (missing) | M | #1580 (same files) | Still no skip link. WCAG A and AA. |
| #1599 | Forced colors | a11y, SHOULD | ready-for-agent (missing) | S | - | Still no forced-colors rules on Checkbox and Radio. Three toolkit files. |
| #1600 | Buttons built by hand | ux, SHOULD | needs-triage (missing) | M | #657 | Design-system rule. NEXT with #657 slice 4d. |
| #1601 | Type and widths have no rule | ux, SHOULD | needs-triage (missing) | M | #657 | Design-system rule. NEXT with #657 slice 4d. |
| #1602 | Colors and icons drift | ux, SHOULD | ready-for-agent (missing) | S (points 2, 4) | - | Owner accepted points 2 and 4. Icon sweep (point 1) touches about 90 files: do it last. |
| #1629 | Product website | enhancement, P2, marketing, component:landing, SHOULD | needs-triage (missing) | L | - | Owner decided: not for launch. Split out the address texts and the redirect into #1281. |

## Labels that are missing

The method uses these label strings, and the repository does not have them. None was created.

1. `needs-triage`: the maintainer needs to evaluate the issue.
2. `needs-info`: waiting on the reporter (here, mostly the owner). The repository has `needs info` (with a space). Proposal: add a `Triage labels` block to `AGENTS.md` that maps the role `needs-info` to `needs info`, so no second label appears.
3. `ready-for-agent`: fully specified, a builder can take it without questions.
4. `ready-for-human`: needs a person (server or account access, design decisions, private material).

The category labels `bug` and `enhancement`, and `wontfix` and `duplicate`, exist.
