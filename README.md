# tigr-xxhash

XXH32 and XXH64 (xxHash) for Tigr: one-shot `xxh32`, `xxh64`, `xxh32_range`, `xxh64_range`, `xxh64_low32`, and streaming `Xxh32` and `Xxh64` (`reset`, `update(data, start, end)`, `digest`). Used for the zstd content checksum and the LZ4 frame checksums.

## Install

```sh
daomai install tigr-xxhash
```

## Import

```tigr
from xxhash import xxh32, xxh64, u64_hex

assert xxh32([], 0) == 0x02CC5D05
assert u64_hex(xxh64([97, 98, 99], 0)) == "44bc2cf5ad770999"
```

`xxh64` returns a `u64`; use `u64_hex`, `xxh64_low32` or the `Xxh64` class when an `int` is needed. XXH32 results are ints in 0 to 4294967295.

## Test

`daomai build tests/test_xxhash.tg --path . --release -o t` then `./t tests/golden.txt`. The golden file holds 556 vectors (lengths 0 to 130 and larger, four seeds) produced by the Rust `xxhash-rust` crate (`tests/reference/rust/xxref`, BSL-1.0, used only as an oracle). The test also checks the published vectors and streaming splits of 1, 5, 13, 32 and 33 bytes. Result: all passed, windows-x64.

## Design

The 64-bit arithmetic uses Tigr's `u32` and `u64` with explicit wrapping operations, since `int` traps on overflow. Input items are masked to a byte. Throughput is not tuned (the checksums are not the bottleneck of the codecs that use them).

## Origin

Implemented from the xxHash algorithm description (https://github.com/Cyan4973/xxHash, BSD 2-Clause; license in `LICENSE-UPSTREAM`).

[LICENSE-APACHE](LICENSE-APACHE), [LICENSE-MIT](LICENSE-MIT), [LICENSE-UPSTREAM](LICENSE-UPSTREAM)
