# Bloody Nevermore

A port of [Nevermore](https://github.com/derekross/nevermore), the Nostr client built around columns, to
[Blood](https://blood-lang.org).

**Early.** It reads: four hashtag columns, live from public relays, with no account. It cannot sign or publish.
Its TLS and cryptography are unaudited.

## Build

Needs Blood 0.0.26, Clang 19 or newer (not 23 before 23.1.8, which Blood warns can miscompile), a Vulkan driver,
wgpu-native v29, and the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig.

```sh
blood test
blood run bloody.main
```

Left and Right move between columns.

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

The notes in the glowing columns are made up. They come from `app/demo.blood`.

[PLAN.md](PLAN.md) says what comes next and what Blood is missing.
