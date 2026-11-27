Project folder: /Users/stephenmalinowski/ClaudeProjects/Eudora

# Handoff: Eudora — 2026nov27 (1)

**Supersedes `handoffs/archive/Eudora_handoff_2026nov16-1.md`.** Its item 1
(Fantasy in F quartet mailing) was not touched this session and still stands
as written there; its items 2–3 are records. nov15-1's items 2–5 (in
`handoffs/archive/`) still stand, with the bounce note under "Key context"
below added to item 3.

---

## ▶ START HERE

Follow `/Users/stephenmalinowski/ClaudeProjects/GenericClaudeSessionStartup.md`:

1. Mount `/Users/stephenmalinowski/ClaudeProjects` (pass the path directly)
   and read `claude-conventions.md`. **Also ask for `~/Eudora`** — item 1
   needs the fake Amazon message in In. Request both together.
2. Read this project's `CLAUDE.md`.
2a. Read `ClaudeProjects/ClaudeManagement/CLAIMS.md` and the `LOG.md`
   entries newer than 2026nov20.
3. Read this handoff.
4. Wait for Stephen.

**One step at a time** — one command, then wait. Nothing actionable after a
command block. No multiple-choice widget; ask in prose. The device shell has
**no Swift**: builds and `swift test` run on his Mac. **Delete permission
lapses on every reconnect** — the scratch-file test before each git session
caught it twice this session.

---

## Next session

### 1. Report Fraud: a choice for a fake Amazon notification

Stephen's request: add a selection to the right-click **Report Fraud**
options to handle mail like the fake Amazon notification now in In
(`~/Eudora/In.mbx`: `From: "Amazon.com" <shipment-tracking@amazon.com>`,
`Subject: Shipped 1 item: Audio`). Not started.

Where things live:
- `EudoraMac/Sources/EudoraStore/FraudReport.swift` — `enum FraudKind`
  (`CaseIterable`): each kind's destination, subject, body and recognition.
- `AppModel.recognizedFraud(messageID:)` (≈ line 4932) and
  `reportFraud(_:messageID:)` (≈ 4948).
- `MessageContextMenu.swift` — `FraudMenuBuilder`, the lazy submenu.

Look first: read the message's headers (is the From forged, or a lookalike
domain? Authentication-Results?), then the existing kinds, then find
Amazon's current address for reporting phishing (web search — it has
changed over the years; don't go from memory). Logic in `EudoraMac/` so
`swift test` covers recognition; add a test.

### 2. Try Make Person Mailbox from Move to — when the occasion comes

`4e40584`. Stephen will try it the next time he sends to a new recipient.
Reviewed, not yet exercised on a real send.

---

## Done this session (2026nov17 – nov20)

All committed; **push pending: 2 commits** (`4e40584`, `9815ef6`) unless he
has pushed since.

- **`4e40584` — Move to ▸ Make Person Mailbox for <Name>…** on one
  successfully *sent* message whose suggestions hold no PEOPLE mailbox: one
  item per To/Cc recipient (not me; none if more than 8). Picking one runs
  `makePersonMailbox(for:recipient:in:)` with the recipient's address;
  `PersonMailbox.scan` already matched To/Cc/Bcc. Not offered during a
  Find, without an index, or on a message already in a PEOPLE mailbox (the
  last two found by a review agent: both would have made a duplicate
  mailbox). Bcc excluded because the suggestions don't ask about Bcc.
  New: `AppModel.PersonOffer`, `personMailboxOffers(for:suggested:)`;
  `MailboxMenuBuilder` gained `personOffers`/`onPerson`.
- **`9815ef6` — Move to on a bounce suggests the failed recipient's
  mailboxes.** In `filingCounts`, a row passing `looksLikeBounce` contributes
  its failed addresses (strict delivery-status, else status text) instead
  of From/To. `bounceStatusText` factored out of `reportedFailures`.
  **Stephen tested it** on the deflorence.com bounce.
- Found Gert van Hoef (Dutch organist who learned BWV 565 from Stephen's
  video) in the mail and on the web — no code.

## Key context added this session

- **Why some bounces stay in In:** the arrival hook files only `5.x.x`
  failures (`BounceReport.addressIsGone`). A `4.4.1` "Connection timed out"
  with `Action: failed` is Postfix giving up after its **5-day** queue
  lifetime — Tigertech's servers. Three arrived nov20 exactly 5 days after
  the MAM4U batches of nov15. Offered Stephen (not decided): file 4.4.x
  give-ups on arrival as reminders without recording the address as bad.
  Until then, the Move to change above is the by-hand path.
- `reference/*.pre-recipient` and `*.pre-bounce` are disposable backups.
