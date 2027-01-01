# translator-models

Unmodified copies of the on-device models used by the Translator app.

| Files | Source | Licence |
|---|---|---|
| `*.tzf.gz`, `tinylid.bin.gz`, `tinypar.tpar.gz` | [dkaraush/tinyasr](https://github.com/dkaraush/tinyasr) at `388ffb2` | Apache-2.0 |
| `*.ttpack.gz` | [dkaraush/tinytranslate](https://github.com/dkaraush/tinytranslate) at `7a5531c` | Apache-2.0 |
| `silero_vad.onnx.gz` | [snakers4/silero-vad](https://github.com/snakers4/silero-vad), via tinyasr | MIT, © Silero Team |

Files over 19 MiB are split so that jsDelivr can serve them (its limit is 20 MB):
`x.gz.0`, `x.gz.1`, ... Concatenate the parts in order to restore `x.gz`. Git's own
blob ids verify each part.

To update: change the pinned revisions in `mirror.sh`, run the **Mirror models**
workflow, then regenerate the app's catalog from the new commit.

`LICENSE` is the Apache-2.0 text. The Silero VAD licence is in `LICENSE-silero-vad`.
