# tigr-xxhash

XXH32 and XXH64 hashes for Tigr, one-shot and streaming, written in Tigr with no dependencies. xxHash is not a cryptographic hash. Tested on Windows x64.

## Install

```
daomai install tigr-xxhash
```

## Quick start

```tigr
from xxhash import u64_hex, xxh32, xxh64

def main() -> None:
    data: list[int] = [97, 98, 99]    # "abc"
    print(xxh32(data, 0))             # 852579327
    print(u64_hex(xxh64(data, 0)))    # 44bc2cf5ad770999

main()
```

Data is a `list[int]` of bytes (0 to 255). The second argument is the seed.

## Imports

| Import | Gives | Pages |
|---|---|---|
| `xxhash` | XXH32, XXH64, streaming hashers, `u64_hex` | [One-shot hashing](xxhash/docs/one-shot.md), [Streaming](xxhash/docs/streaming.md) |

Full index: [xxhash/docs/README.md](xxhash/docs/README.md). Licence: MIT or Apache-2.0.
