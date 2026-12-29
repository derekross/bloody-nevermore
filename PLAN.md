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

## Steps

[PARITY.md](PARITY.md) lists Nevermore's features one by one, and which work here.

1. **Deck.** Columns, focus, Gothic colours. *Works.*
2. **Reading.** bloodstr client, profiles, a public feed. No account, nothing signed.
   *Works: columns of hashtags and people, names, links, mentions, quoted notes, threads, pictures on request, and the
   cheap spam rules of nm-trust. To do: articles, moving GIFs, notes that only other relays have.*
3. **Store.** Columns paint from disk first. *Works: notes, names and quotes come from disk in the first frame, also
   offline; deletions are asked for and kept. A file that cannot be opened is left alone, and nothing is saved then.*
4. **Sign-in.** NIP-46 only, as in Nevermore: no nsec, ever. Needs the Secret Service package.
5. **Writing.** Notes, replies (kind 1111 only), reactions, reposts. Every signature shown first.
6. **Trust.** Web of trust, spam, TrustR.
7. **Messages and zaps.** Not before the store is encrypted.
8. **The rest.** Articles, skins, assistant, media, Nests, Android.

## Rules

- Blood's TLS and cryptography, and bloodstr's, are unaudited. Test accounts only until that changes.
- The Rust Nevermore stays the real one.
- Blood breaks code between releases: `workspace.blood` pins the compiler.
