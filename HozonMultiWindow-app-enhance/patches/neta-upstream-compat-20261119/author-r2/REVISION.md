# Revision 2 — bounded version-tag work

The first revision is preserved in `../author`. Standards review found that `agrees` precedes LyricDocument's line limit and repeated ti tags can cause repeated Pattern compilation. This revision changes only NetaSessionLyrics: compute the expected title version mask once for the whole document and the actual mask once per ti tag, and replace the exact `(?<![a-z])token(?![a-z])` test with an ASCII-letter boundary scan. The recognized version list, bit positions, Chinese substring behavior, title/artist/length acceptance and all lifecycle behavior remain unchanged. No new acceptance policy or parser limit change is authorized.

A complete production-to-r2 diff and a separate r1-to-r2 diff accompany the new seal. The fixed generator's 31 guards and run function remain unchanged; generation and actual SDK/host ABI plus strict API28 readback run again without installation.
