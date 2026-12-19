# Briefs of the first wave of the milestone 1.0 (2026-12-19)

Source: `triage/milestone-1.0-triage-2026-12-18.md` on this branch, wave 1. Each section is the brief of one helper. The working rules of a builder (clone, tests, commit, public text) are given with the task; this file holds the scope and the decided rules. `main` was at `9b60d9cc` when this file was written.

A design brief asks for a design file in `documentation/design/<topic>/design.md` (the rules of that folder are in `documentation/design/README.md`): numbered decisions, each with its reason and the option that was refused; the facts of the code with file and line; the cut in slices that fit one pull request each; a section "Questions for the owner", each with a recommended answer. A design changes no code.

## 1. Report content, design only (#1394)

1. Read: the issue and its comment; `documentation/design/notifications/design.md` (the Care list, the account messages: #1480 sends the result of a report); `documentation/architecture/roles-and-permissions.md` (the right "delete content", ADR 0017); ADR 0043 and 0050 (what a delete leaves); ADR 0028 (direct messages) and the block rules; the content policy and the privacy policy in `resources/legal-templates/` and `deploy/knowii.net/legal/`; the retention tasks (ADR 0030).
2. Scope of the design: points 1 to 6 of the issue with the six details of its comment. Reported kinds: a post, a comment, a chat message, a direct message, a resource, a member profile. The queue is for the moderators with "delete content", the admins and the owner.
3. Decided: a direct message is shown to the moderators only when one of its participants reports it. Several reports of one person on one content count once. The content of the owner, the admins and the moderators can be reported to the owner only if the design finds a simple rule; else it is out, as in the comment.
4. Out of scope: word filters, the deactivation of a member (#1395 moves out of 1.0: the queue offers "remove the member" that exists), restrictions of chat.
5. The legal part: name the duty of the Digital Services Act that applies to a small operator (a statement of reasons to the author, an answer to the reporter), with the official article numbers, and write the proposed words of the content policy, of the privacy policy (who sees a report, the retention period) and of the register of processing as proposals. The owner reads all legal words once before the first deployment: do not ask about them.
6. API parity is a rule: every screen action has its API route and its token ability.
7. Deliver: the design file, the list of slices (server first, then screens), and the questions.

## 2. Locked spaces, design and ADR only (#1421)

Waits for the answer of the owner on the scope (recommended: points 1, 2 and 5 of the issue; the course outline and the visitor variant later).

1. Read: the issue and its comment; ADR 0025 and 0041 (access groups; the design changes point 5 of ADR 0025); ADR 0044 (what a visitor never gets); ADR 0047 (entitlement rules); `Space::openingAccessGroupIds()`, `SpacePolicy::view`, the navigation query and the real-time channels of a space; #1579 (the lock and the dot in the space navigation: it lands first and this design reuses its lock).
2. Scope of the design: a setting "show to members without access" (decide: per space, per space group, or both), the lock in the navigation, the lock screen (a title, a Markdown text, an optional image, a list of ways in: a name, a short text and a link), and the list of everything that a locked space must not give away (titles, counts, members, activity, channels, search, notifications, exports, the API), each with the test that proves it.
3. Decided: the platform does not sell; a way in is a link. Nothing made for one community (a general setting only).
4. Deliver: the design file, the text of the new ADR (the number is given by the main session), the slices, the questions.

## 3. Onboarding, design only (#1398)

Waits for the answer of the owner on the scope (recommended: default access groups for new members, the landing space, the "Getting started" card of the UI review; no welcome message, no welcome email, no checklist by the managers).

1. Read: the issue and its four comments; #1575 (no next step for a new member or a new owner), #1399 (the community home feed shares the page); ADR 0057 (the landing after the address check); ADR 0025 and 0047 (access groups by rule: a default group must not be one that an entitlement rule gives); the invitation flow (ADR 0061, 0062).
2. Scope of the design: the setting "access groups of every new member", the first page of a new member and the default page of a returning member, the "Getting started" card (three steps that tick themselves, hidden once done, a stored state per member: say what personal data it adds and the policy words).
3. Deliver: the design file, the slices, the questions.

## 4. Import of the members, the invitations and the tags (#1396, build)

1. Read: the issue and its three comments; ADR 0060 (member tags), 0061 (bulk invitations from a CSV file, the daily caps), 0062 (invite links), 0063 ("Show me in the member list"); the instance cap of invitation mails (#1713, merged as #1728); `php artisan communities:export` and `users:export` as the models of an operator command with a runbook; `documentation/runbooks/`.
2. Build: an operator command that reads an audience CSV file and a mapping file, and makes invitations through the SAME action as the bulk invitations of #1390 (no second path that could skip a rule, a cap or a mail limit). It never creates an account. It skips an address that is a member already. `--dry-run` prints what it will do and changes nothing. The report at the end counts invited, skipped and refused rows, each refused row with its reason and its row number, and never prints more of an address than the existing import report does.
3. The mapping file (JSON or YAML, choose what the repository already reads): an old tag or an old access name gives the access groups and the member tags of the platform; a column says which rows are invited (so the owner decides on the day who is invited: the members only, or also the people who never joined); unknown values of the file refuse the run in the dry run, with the list.
4. The column names of the audience file are configuration of the mapping file, not code: the command knows no tool by name. Use a synthetic audience file in the tests (invented people, `example.com` addresses). No real export enters the repository.
5. The choice "hidden from the member list" is carried: when the mapping names a column for it, the invitation keeps the choice and the membership starts with it (ADR 0063). If the invitation cannot carry it today, add the smallest field that does, with its API field.
6. The caps: read how the daily caps and the instance cap count. The command does not go around a cap. It stops cleanly at a cap, says how many rows are left, and a second run continues without a double invitation (the same file can run every day until it is done). The runbook says how an operator plans the days.
7. The runbook `documentation/runbooks/` for the day of the move: the order of the steps, who gets which mail, how to check the result, the deletion of the export file after the move.
8. ADR number: 0079, only if a decision needs one (the carried choice does).
9. Out of scope: the history (#1431), the invitation mail of the move and the carried notification choices (#1481), custom profile fields (#1403), a read through the API of another tool.

## 5. Event notifications in the application, part E4 (#1482, build)

1. Read: the issue and its comment; `documentation/design/events/design.md` sections 8.1 to 8.6; `documentation/design/notifications/design.md` sections 3 (rows 25 to 29), 4.F and 9.11 (the accessibility test is part of the definition of done); ADR 0042 (the `Notify` action and the kinds), 0048, 0053; the reminders of the calendar file slice (#1708) if any.
2. Build part E4 only: the kinds 25 to 29 in the application (event created under "Following"; moved or cancelled at level 1 for Yes and Replay only; reminders at 24 hours and at 1 hour for Yes only; replay ready), the reminders command with its guards and its place in the scheduler, the API parity of each kind, "Why did I get this?" for each kind. No count of people as pressure.
3. Out of scope: part E5 (the emails, after #1393), the "Coming up" block of the weekly summary (#191).
4. ADR number: 0080.
5. The privacy policy: if a kind stores something new about a person, write the proposed sentence in the policy and in its template, and list it in the pull request text (the owner reads all legal words once before the first deployment: do not ask about them).

## 6. Join and leave texts (#1578, build)

The issue is the brief: its four points with the proposed fixes and the evidence lines. Build all four. The words of the issue are the words to use, with the name of the community in place of "Atlas Garden". Before and after pictures are made by the main session after the merge.
