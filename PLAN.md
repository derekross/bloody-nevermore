# Plan

Checked on 2026-12-29 against Blood 0.0.26 and bloodstr `deb5dd5`.

## Size of the port

Nevermore is about 55,000 lines of Rust, 15,000 of QML and 9,300 of Kotlin.

## What exists

| Need | Use | State |
|---|---|---|
| Events, NIPs, relays, NIP-46, NIP-47, NIP-77, Blossom, proof of work | [bloodstr](https://github.com/nostr-net/bloodstr) (MIT) | On 0.0.26: 1547 offline tests pass, and 10 wallet tests do not compile (`pkg/nostr/client/wallet/live.blood:183`, `cannot_mutate_immutable_borrow`; it is written for 0.0.25). Not fixed here. Began as a port of rust-nostr, which Nevermore uses. Unaudited, first commit 2026-12-28 |
| Windows, layout, text, controls | `ui` | Renders on Linux here |
| Pictures (JPEG, PNG, GIF, WebP) | `image`, `http` | JPEG and PNG shown here; the others from its README |
| SQLite | `bsqlite`, under bloodstr's `nostr.sqlite` | Keeps notes here; `sqlite3` reads the file and finds it sound; no encryption |
| Markdown, regex, MCP | `md`, `regex`, `mcp` | Not looked at |

## What has to be built

Each as its own package, so other Blood programs can use it. Blood takes no outside pull requests.

| Library | Why | Needed for |
|---|---|---|
| D-Bus and Secret Service | `ui.desktop` has no credential store on Linux | Sign-in |
| Linux desktop: notifications, file dialogs, opening links | `ui.desktop` returns `Unsupported` on Linux | Daily use |
| Encrypted store | Nevermore's database is SQLCipher; `bsqlite` has no encryption | Storing DMs |
| Sideways scrolling | `ui` scrolls only vertically (blood#11632) | Smooth decks; whole-column steps until then |
| Scrolling to a place | `ui` cannot scroll a plain list to one of its items | Opening a long thread at the note clicked, not at its top |
| Font fallback | `ui` on Linux has one fallback font, DejaVu Sans: emoji and Chinese, Japanese and Korean show as boxes | Reading most feeds |
| Waking the window | `ui.run` cannot be woken from another task, so the window looks for news every 250 ms | Idle power use |
| Selectable text | `ui` has none for read-only text (blood#11715) | Copying from notes |
| AAC and MP3 decoding, video | `audio` reads WAV, `flac` reads FLAC | Media |
| Opus, MoQ | None found | Nests rooms |

`ui` on Linux also has no screen reader support and no input methods under Wayland.

## Where it stands

**On hold since 2026-12-29.** The deck, public reading and the store work; [PARITY.md](PARITY.md) lists what does not.
Nevermore itself still changes, and Blood is young. Worth another look when:

- `ui` shows emoji and scrolls sideways,
- Blood's TLS and cryptography have been audited,
- Blood releases stop breaking code.

First thing then: update the pinned compiler and bloodstr, and compare PARITY.md with the Nevermore of that day.

## The plan for full parity

The goal is every line of PARITY.md on the Linux desktop. Android, macOS and Windows come after. What `ui` lacks would
be patched in a public fork, with each patch offered to Blood in an issue.

### Layout

| Package | Holds | Now |
|---|---|---|
| `core` | Decks, column specs, cards, content, trust rules; no I/O | exists |
| `feed` | Relays, outbox routing, lookups, counts, store | exists |
| `media` | Pictures, avatars, GIFs, later video | exists |
| `app` | Window, screens, keys | exists; `main.blood` (about 470 lines) is split by screen first |
| `account` | Signer, signature log, publishing, lists | new |
| `private` | Encrypted rows, messages, wallet | new |
| `dbus` | D-Bus client over `std.sys.Unix`, Secret Service, notifications, file dialogs (portal) | new, usable by others |
| `assistant` | Claude Code / OpenCode, column proposals, MCP | new |

**Reuse, not rewrite**
- bloodstr (`pkg/nostr`): NIP-46 (`client/signer/remote.blood`), NIP-47, 17/44/59, 51, 57, 65, 23, 25, 18, 22, 53, 58,
  84, 88, 11, 13, Blossom, `nostr.Outbox` with `nostr.sqlite.Outbox`, relay auth, sync.
- Blood: `md` (Markdown), `image`, `mcp`, `quic`, and `ui.kit` for avatars, menus, dialogs, tabs, tooltips and toasts.
- Nevermore's rules, ported with their tests: `feedspec.rs`, `colform.rs`, `decks.rs`, `rows.rs`, `kinds.rs`,
  `content.rs`, `wot.rs`, `spam.rs`, `attest.rs`, `trustr.rs`, `nip85.rs`, `lists.rs`, `zaps.rs`.

### Milestones

Each ends with a build to try and an updated [PARITY.md](PARITY.md).

**1. Look like Nevermore.** The toolkit fork: sideways scrolling, several fallback fonts with colour emoji, scrolling to
an item, several styles in one text, waking the window. Then avatars, card layout, picture grid and viewer, moving
GIFs, context menus, copying, h/l and j/k keys, and the Gothic, Neon and Omarchy skins (from `Skin.qml`).
Avatars and pictures follow Nevermore's loading rules, checked in its code first.

**2. Read everything.** Profiles with header and tabs, reposts, counts of replies, likes, reposts and zaps, articles
with Markdown and highlights, every other card in `kinds.rs`, link previews, search (local and NIP-50), relays per
author instead of three fixed ones.

**3. Decks and columns.** Column specs in Nevermore's format, so a column means the same in both apps. Column builder,
list and relay columns, sorting and filters, several decks with icons and the side rail, command palette, settings,
relay details.

**4. Sign in.** `dbus` with Secret Service (GNOME Keyring here). NIP-46 only: `bunker://` and `nostrconnect://`, never
an nsec. Accounts, home feed, notifications, relay auth, signature confirmation and log.

**5. Write.** Notes, comments (kind 1111 only, never kind 1 replies), reactions, reposts, quotes. Composer with
mentions, emoji, GIF picker, Blossom uploads, proof of work and drafts. Articles, polls, picture posts. Follows, mutes,
bookmarks: changed one entry at a time, and never written if the current list cannot be read. Profile editor, reports,
decks synced between devices.

**6. Trust.** Web of trust, spam collapsed with its reason and openable, compromised and moved keys, NIP-85, TrustR.

**7. Messages and zaps.** Messages, wallet secrets and drafts are encrypted row by row, with the key in the keyring.
Then NIP-17 with files and Requests, and NIP-47 zaps with a cap per zap, a daily budget and confirmation.

**8. Assistant.** Column proposals with preview, summaries, search, approval tray.

**9. Video, live, audio rooms.** Blood has no video or Opus; FFmpeg, Opus and PipeWire could be linked, which is not decided. Video and voice notes, zap.stream with chat, Nests
(MoQ over `quic`, checked against Nevermore's `nm-nests`).

**10. Finish.** Arch package and AppImage, CI, speed on a big store, spell check, and a last pass through both apps
side by side. A line is ticked only after that comparison.

### Risks

- **Unaudited security.** Blood's TLS and cryptography, and bloodstr's, have had no audit. Milestones 4 to 7 use a
  throwaway account and a test wallet with a tiny balance. No real account before that changes.
- **Encryption differs from Nevermore.** Nevermore encrypts the whole database. Here public notes stay readable on
  disk, which shows what somebody reads. Encrypting whole pages beneath `bsqlite` is worth a trial
  first.
- **Blood changes fast.** Each release can break code and the fork. The compiler stays pinned; upgrades are their own
  commit between milestones.
- **Two unproven parts:** the toolkit patches (milestone 1) and MoQ (milestone 9). Each starts with a small trial.

### Checks

- `blood test`, `blood lint` and `blood check` before each commit. The one known error, in bloodstr's wallet code, must
  be solved before zaps.
- Ported rules run Nevermore's own test cases, so both apps give the same answer.
- Signing and publishing run against a local relay (`nak serve`) with throwaway keys, never public relays.
- Headless pictures of each screen are compared with Nevermore's, including offline, a damaged file and an empty state.
- Real-window checks (clicking, scrolling, resizing, typing) are done by hand after each milestone.

## Rules

- Blood's TLS and cryptography, and bloodstr's, are unaudited. Test accounts only until that changes.
- The Rust Nevermore stays the real one.
- Blood breaks code between releases: `workspace.blood` pins the compiler.
