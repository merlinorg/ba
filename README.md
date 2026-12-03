# Bananaland

![The !Ba demo](ba.png)

**[Watch it in your browser](https://merlinorg.github.io/ba/)**

`!Ba` — *Bananaland* — is an Acorn Archimedes demo written around
1990–1992 by SICK ("the Slightly Intelligent Crazy Rosebi"): Merlin
Hughes, Conrad Hughes and Andrew Block.

BBC BASIC V with inline ARM2 assembler; the released parts are
LZ-compressed with the demo's own packer and unpacked by tiny loader
stubs at fixed addresses. Recovered in 2026 from PackDir backups of a
1990s SCSI drive.

- `ba.adf` — 800K ADFS floppy image of the pre-release demo (v2.01).
  The later v2.02 build reboots under Arculator and Archimedes Live, so
  it is not included.
  Mount in Arculator or RPCEmu and double-click `!Ba`.
- `adfs/` — the original `Src` source tree, byte-exact, plus the
  `Library` it expects at `$.Library`. RISC OS metadata is kept as
  `,xxx` filetype and `,load-exec` filename suffixes.
- `src/` — the same sources in readable form: BASIC detokenised to
  `.bas`, Obey scripts to `.obey`, text to UTF-8 `.txt`.

GPL-3.0-or-later — see [LICENSE](LICENSE).
