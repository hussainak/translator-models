# tarjuman-models

Unmodified copies of the on-device models used by the Tarjuman app.

| Files | Source | Licence |
|---|---|---|
| `*.tzf.gz`, `tinylid.bin.gz`, `tinypar.tpar.gz` | [dkaraush/tinyasr](https://github.com/dkaraush/tinyasr) at `388ffb2` | Apache-2.0 |
| `*.ttpack.gz` | [dkaraush/tinytranslate](https://github.com/dkaraush/tinytranslate) at `7a5531c` | Apache-2.0 |
| `silero_vad.onnx.gz` | [snakers4/silero-vad](https://github.com/snakers4/silero-vad), via tinyasr | MIT, © Silero Team |

`SHA256SUMS` covers the compressed files.

The files are published as [release](../../releases) assets, not in git. To publish
a new set, change the pinned revisions in `mirror.sh`, then run the **Mirror models**
workflow with a new tag.

`LICENSE` is the Apache-2.0 text. The Silero VAD licence is in `LICENSE-silero-vad`.
