# Parity with Nevermore

What Nevermore 1.0.23 does, and what of it works here. `[x]` works, `[~]` works in part, `[ ]` is missing.
Taken from Nevermore's README and screens on 2026-12-29. A line counts as done when it works like Nevermore's.

"Account" marks what needs sign-in first. "Library" marks what Blood has nothing for yet (see PLAN.md).

## Look and feel

- [~] Columns side by side (whole-column steps; smooth sideways scrolling needs a library)
- [ ] Avatars, with Ditto shapes
- [ ] Profile pictures and banners in the profile header
- [ ] Counts of replies, reposts, likes and zaps on a card
- [ ] Image viewer, picture grid, several pictures side by side
- [ ] Emoji and CJK text (library), custom emoji
- [ ] Decks: several, with icons, a side rail, switching
- [ ] Column widths, column builder and editor
- [~] Skins (Gothic only; not Neon, nor Omarchy following the live theme)
- [~] Keys (arrows and Escape; not h/l, j/k, r, f, b, z, n, a, e, /, Ctrl+K, Ctrl+Tab)
- [ ] Command palette
- [ ] Settings, relay details (NIP-11)
- [ ] Context menus, copying text and links, event JSON
- [ ] Selectable text (library), spell check

## Reading

- [x] Hashtag columns
- [~] Person columns (notes only: no header, follow counts, or tabs for replies, articles and media)
- [~] Threads (flat list; not opened at the clicked note)
- [x] Links, mentions, quoted notes
- [~] Pictures on click (no moving GIFs)
- [ ] Search, local and NIP-50
- [ ] Relay columns, list columns, custom columns with sorting and reply rules
- [ ] Reposts as cards
- [ ] Articles with Markdown, highlights
- [ ] Polls, calendar events, listings, git, apps, nsites, badges, emoji packs, voice notes, people lists
- [ ] Link previews
- [ ] Video (library)
- [ ] Relays per author (outbox model); three built-in relays only
- [ ] Home feed of people you follow (account)
- [ ] Notifications (account)

## Account and writing (all need an account)

- [ ] Sign-in with a remote signer (NIP-46), secrets in the system keyring (library)
- [ ] Notes, comments (kind 1111), reactions, reposts, quotes
- [ ] Mentions, custom emoji, GIF picker, uploads to Blossom, proof of work, drafts
- [ ] Articles, polls, picture, video and voice posts
- [ ] Follow, mute, bookmark and other lists, edited one entry at a time
- [ ] Profile editor, reports
- [ ] Confirmation and a log of every signature
- [ ] Decks synced between devices

## Trust

- [~] Spam rules (repeats and stuffing; hidden and counted, but cannot be shown again)
- [ ] Web of trust, collapsed strangers with the reason (account)
- [ ] TrustR and NIP-85 rankings (account)
- [ ] Compromised and migrated keys

## Messages, money, media

- [ ] Private messages (NIP-17), files, voice, Requests (account, encrypted store)
- [ ] Zaps, wallet connection with limits (account)
- [ ] Live streams with chat (library for video)
- [ ] Nests audio rooms (libraries for Opus and MoQ)

## Assistant

- [ ] Summaries, column proposals, search and explanations, approval tray

## Underneath

- [x] Columns paint from disk first, reading offline, deletions honoured
- [ ] Encrypted store (library)
- [ ] macOS, Windows and Android; packages and releases
