Project folder: /Users/stephenmalinowski/ClaudeProjects/Eudora

# Handoff: Eudora — 2026dec02 (1)

**Supersedes `handoffs/Eudora_handoff_2026nov27-1.md`** (move it to
`handoffs/archive/`). Its item 1 (Report Fraud choice for the fake Amazon
message) is **dropped**: the message was genuine (see Key context). Its item
2 still stands as item 1 below. nov16-1's item 1 (Fantasy in F quartet
mailing) and nov15-1's items 2–5, in `handoffs/archive/`, still stand.

---

## ▶ START HERE

Follow `/Users/stephenmalinowski/ClaudeProjects/GenericClaudeSessionStartup.md`:

1. Mount `/Users/stephenmalinowski/ClaudeProjects` (pass the path directly)
   and read `claude-conventions.md`. Ask for `~/Eudora` only if a task needs
   live mail.
2. Read this project's `CLAUDE.md`.
2a. Read `ClaudeProjects/ClaudeManagement/CLAIMS.md` and the `LOG.md`
   entries newer than 2026nov28.
3. Read this handoff.
4. Wait for Stephen.

**One step at a time**: one command, then wait. Nothing actionable after a
command block. No multiple-choice widget; ask in prose. The device shell has
**no Swift**, so builds and `swift test` run on his Mac. **Delete permission
lapses on every reconnect and every folder re-grant**: do the scratch-file
test before each git session (it caught the lapse twice more this session).

---

## Next session

### 1. Try Make Person Mailbox from Move to — when the occasion comes

`4e40584`. Stephen will try it the next time he sends to a new recipient.
Reviewed, not yet exercised on a real send.

### 2. (Offered, not decided) file 4.4.x bounce give-ups on arrival

From nov27-1's Key context: Postfix's 5-day `4.4.1` "Connection timed out"
failures stay in In because only `5.x.x` failures are filed. The idea is to
file them as reminders without recording the address as bad. Stephen hasn't
decided.

---

## Done this session (2026nov27 – dec02)

All committed, tested by Stephen, and pushed except this handoff's own
commit.

- **`7c215f0`: From line shows non-ASCII characters in bold red.** Prompted
  by a USPTO scam from `teas@uspto.gọv`, where the "ọ" is U+1ECD. New
  `NonASCIIRuns` (EudoraStore) splits the text by Character, so a decomposed
  o + combining dot is marked whole, with tests. `ContentView.headerLine(_:_:markNonASCII:)`
  plus `nonASCIIMarked` builds one concatenated `Text`. Only the preview's
  From line uses it; To, Date, full headers and the message list don't.
  Known gap: a domain written in its encoded `xn--` form shows only ASCII,
  so nothing turns red.
- **`e983662`: a blocked image inside a link no longer breaks the link.**
  The remote-image box was an `<a>` to the image URL. Inside an image button
  (`<a href=…><img></a>`) that made a nested `<a>`, which WebKit resolves by
  closing the outer link, so a click reached only the image. Now
  `BodyRenderer.isInsideLink` tracks `<a>`/`</a>` between images, and inside
  a link the boxes are `<span>`s ("blocked remote image (link)",
  "IMAGE (link)") so the click follows the real link. Tests added.
  Confirmed on the vehicle-donation message in In.

## Key context added this session

- **The "fake" Amazon message was real.** DKIM, SPF and DMARC all passed for
  amazon.com via Amazon SES. It was Stephen's own order, placed over a month
  earlier. Lesson: check authentication headers before building a fraud kind.
- **How the USPTO recognizer caught `uspto.gọv`:** `FraudRecognizer` needs
  both an exact `uspto.gov` domain (or subdomain) and a passing uspto.gov DKIM
  signature in the topmost `Authentication-Results`. A homograph fails the
  first test, and a forged real address would fail the second.
- **A detour this session (MAM, not Eudora):** applytiming and mam_watcher
  changes were made here by mistake. They're recorded in
  `~/tools/applytiming/applytiming_handoff_2026nov28-1.md` and committed in
  `~/mam` (`de8683ff5`). The MAM thread owns them, not Eudora.

The user will likely start with something new from his mail, or with item 1
once he has sent to a new recipient.
