# tigr-xxhash

XXH32 and XXH64 non-cryptographic hashes, one-shot and streaming, implemented in pure Tigr. Used internally by tigr-zstd for content checksums and suitable for hash maps, deduplication, and fast file fingerprinting.

## Install

```
daomai install tigr-xxhash
```

## Quick start

```tigr
import xxhash

data: list[int] = [104, 101, 108, 108, 111]  # b"hello"

# One-shot hashes
h32: int = xxhash.xxh32(data, 0)
h64: xxhash.u64 = xxhash.xxh64(data, 0)
print(xxhash.u64_hex(h64))

# Streaming XXH64
s: xxhash.Xxh64 = xxhash.Xxh64()
s.reset(0)
s.update(data, 0, len(data))
result: xxhash.u64 = s.digest()
```

## API

### `xxh32(data: list[int], seed: int) -> int`
XXH32 of the whole byte list. Returns an `int` in `0..4294967295`.

### `xxh32_range(data: list[int], start: int, end: int, seed: int) -> int`
XXH32 of `data[start:end]` with a 32-bit seed.

### `xxh64(data: list[int], seed: int) -> u64`
XXH64 of the whole byte list.

### `xxh64_range(data: list[int], start: int, end: int, seed: int) -> u64`
XXH64 of `data[start:end]` with a 64-bit seed.

### `xxh64_low32(data: list[int], seed: int) -> int`
Least significant 32 bits of XXH64. This is the value used as the zstd content checksum.

### `u64_hex(value: u64) -> str`
16 lowercase hexadecimal digits of a `u64`.

### `Xxh32`
Streaming XXH32 hasher.

- `reset(seed: int) -> None` — start a new hash with a 32-bit seed.
- `update(data: list[int], start: int, end: int) -> None` — hash `data[start:end]`.
- `digest() -> int` — the XXH32 of everything hashed so far; hashing may continue.

### `Xxh64`
Streaming XXH64 hasher.

- `reset(seed: int) -> None` — start a new hash.
- `update(data: list[int], start: int, end: int) -> None` — hash `data[start:end]`.
- `digest() -> u64` — the XXH64 of everything hashed so far.
- `digest_low32() -> int` — least significant 32 bits of the digest.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ❌ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
