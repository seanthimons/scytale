# CIPHER contract provenance

[specmill-schemas PR 3](https://github.com/seanthimons/specmill-schemas/pull/3)
supplied the [handwritten capture at commit 14cde26435b30259ee6b5758de9b7ade629ad938](https://github.com/seanthimons/specmill-schemas/tree/14cde26435b30259ee6b5758de9b7ade629ad938/captures/cipher/handwritten).

The [local schema](openapi.json) is a byte-for-byte copy of
`cipher.handwritten.openapi.json`. The [original manifest](manifest.csv)
retains that filename and records SHA-256
`1409393005a2b6dc708d6d47927ac49c9a6ce4b6163aa4c41e92d18e50d321ef`.
The generator checks the local file against the manifest before each run.

The schema was hand-authored from public client observations on 2026-12-18.
It covers 64 GET operations and one POST that returned HTTP 200. UL did
not supply this contract. The [endpoint notes](NOTES.md) explain the 18
excluded routes and sampling limits. The [data guide](DATA-ACCESS.md)
describes the separate Figshare publications verified on 2026-12-21.
Only local file references in those two notes were adjusted for this layout.

The offline [article fixture](../tests/testthat/fixtures/articles.json)
keeps IDs, versions and selected file metadata from the seven public
Figshare version endpoints listed in the data guide. It contains no
database contents. The fixed request examples in service YAML use the
observed sample inputs and preserve the original HTTP parameter names.
