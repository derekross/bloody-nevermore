![Bloody Nevermore: Nostr, written in Blood. Early preview.](docs/title.jpg)

# Bloody Nevermore

[Nevermore](https://github.com/derekross/nevermore), the Nostr client built around columns, partly ported to
[Blood](https://blood-lang.org).

![Four columns of notes, side by side](docs/columns.png)

*The real window, with made-up notes.*

> **On hold since December 2026.** This is a working experiment, not a coming release. Nevermore is still changing, and
> Blood is young: its window toolkit cannot show emoji or scroll sideways yet, and its cryptography is unaudited. The port
> goes on when Blood is further along. [PARITY.md](PARITY.md) shows what works, [PLAN.md](PLAN.md) what is left.

## Early preview

- It reads: columns of hashtags and people, quoted notes and threads, live from public relays, with no account.
- It cannot sign in, sign or publish yet.
- Hashtag columns leave out repeated texts, hashtag stuffing, and all but the newest five notes of an author. There is
  no web of trust yet, so spam and abuse still get through.
- Pictures load when you click them, never before: loading one shows its site your address.
- Emoji, Chinese, Japanese and Korean show as boxes for now.
- Tried on Linux only.
- Blood is young. Its TLS and cryptography, and those of the Nostr library used here, are unaudited.

For daily use, take [Nevermore](https://github.com/derekross/nevermore). [PLAN.md](PLAN.md) says what Blood is
missing.

## Build

Needs Blood 0.0.26, Clang 19 or newer (not 23 before 23.1.8, which Blood warns can miscompile), a Vulkan driver,
wgpu-native v29, and the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig.

```sh
blood test
blood run bloody.main
```

- Left and Right move between columns, with Shift they move the column itself.
- "Add a column" takes a hashtag or an npub, the × closes one. The list is kept in `~/.config/bloody-nevermore/columns`,
  one a line.
- Notes and names are kept in `~/.local/share/bloody-nevermore/notes.sqlite`, 20,000 notes at most, so columns fill at
  once and can be read offline. The file is not encrypted; it holds public notes only. Delete it to start afresh. Notes
  that their authors have since deleted go when the relays say so.
- A click on a note, or on a quoted one, opens its thread in a column beside it. Escape closes the thread.
- Links open in your browser, through `xdg-open`.

`blood run bloody.demo.main` opens the same window with the made-up notes and asks no relay.

For a picture without a window, which waits 8 seconds for the relays first:

```sh
blood build bloody.main -o build/bloody
BLOODY_SETTLE=1 ./build/bloody --headless-render build/deck.png --frames 2
```

`blood check` reports one error, in the wallet code of the bloodstr dependency (see PLAN.md). The program does not
use that code, and builds.

## The film

`film/` holds "Rewritten", a thirty-second film for the project, picture and sound, written in Blood for
[Bloodshot](https://github.com/anomalyco/bloodshot). With a Bloodshot checkout in `~/Projects/bloodshot`:

```sh
film/make.sh
cd ~/Projects/bloodshot && ./target/rewritten --render rewritten.mp4
```

At full quality that takes hours, even on a fast graphics card. `BLOODSHOT_SPP=10` in front, with
`--size 960x540 --scale 1` behind, gives a grainy one in minutes.

## Thanks

[Blood](https://github.com/anomalyco/blood) and Bloodshot by Anomaly, and
[bloodstr](https://github.com/nostr-net/bloodstr), the Nostr library underneath.

## License

[MIT](LICENSE). The title's font, Pirata One, is under the [SIL Open Font License](film/fonts/OFL.txt).
