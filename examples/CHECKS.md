# Usage

## Building

```bash
cargo build --example check        # compile only
```

## Running

```bash
cargo run --example check          # compile (if needed) and run
```

## Running while testing

- Options go after `--`, so cargo doesn't take them as its own:

```bash
  cargo run --example check -- --watch 60
  cargo run --example check -- --expect-none
```

- The binary ends up at target/debug/examples/check, so you can rerun it directly without cargo.
- A small /tmp needs TMPDIR pointing into your home, as before

```bash
TMPDIR=~/tmp cargo run --example check
```
