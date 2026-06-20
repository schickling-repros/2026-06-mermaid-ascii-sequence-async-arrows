# mermaid-ascii — sequenceDiagram async / lost-message arrows fail to parse

`mermaid-ascii` rejects the async and lost-message arrow types (`-x`, `--x`,
`-)`, `--)`) as `invalid syntax`, aborting the whole diagram. Only the sync
arrows (`->>`, etc.) are accepted.

## Reproduction

```bash
mermaid-ascii -f repro.mmd
# or: ./run.sh   (also shows the sync arrow rendering as a control)
```

`repro.mmd`:

```mermaid
sequenceDiagram
    A-)B: async
    A-xB: lost
```

## Expected

These arrow types parse and render (e.g. an `x` arrowhead for lost messages
and an open/async arrowhead for `-)`), as mermaid.js does. At minimum they
should not abort the whole diagram.

## Actual

```
level=fatal msg="failed to parse sequence diagram: line 2: invalid syntax: \"A-)B: async\""
```

Each arrow type fails the same way:

| Arrow | Meaning (Mermaid)              | Result         |
| ----- | ------------------------------ | -------------- |
| `-x`  | solid, async, lost message     | invalid syntax |
| `--x` | dashed, async, lost message    | invalid syntax |
| `-)`  | solid, async (open arrowhead)  | invalid syntax |
| `--)` | dashed, async (open arrowhead) | invalid syntax |

For contrast, the sync arrow renders fine (`sync-control.mmd`):

```
sequenceDiagram
    A->>B: sync
```

## Valid Mermaid (renders elsewhere)

This is valid Mermaid syntax. The same snippet renders correctly in
mermaid.js and in `mmdr` (the Rust renderer, mermaid-rs-renderer).

## Versions

- `mermaid-ascii`: git rev `6fffb8e` (`1.2.0-unstable`, built 2026-04-27).
  There is no `--version` flag, so the git rev is the identifier.
- OS: Linux x86_64

## Related Issue

https://github.com/AlexanderGrooff/mermaid-ascii/issues/69
