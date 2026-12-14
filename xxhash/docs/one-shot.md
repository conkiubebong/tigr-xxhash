# One-shot hashing

| Function | Returns |
|---|---|
| `xxh32(data: list[int], seed: int) -> int` | XXH32 of the whole list, in 0 to 4294967295 |
| `xxh32_range(data: list[int], start: int, end: int, seed: int) -> int` | XXH32 of `data[start:end]` |
| `xxh64(data: list[int], seed: int) -> u64` | XXH64 of the whole list |
| `xxh64_range(data: list[int], start: int, end: int, seed: int) -> u64` | XXH64 of `data[start:end]` |
| `xxh64_low32(data: list[int], seed: int) -> int` | the lowest 32 bits of XXH64, as used by the zstd content checksum |
| `u64_hex(value: u64) -> str` | 16 lowercase hexadecimal digits |

## Input

Data is a `list[int]` of bytes. Only the low 8 bits of each element are hashed.

The range functions hash from `start` up to, but not including, `end`, without copying the list. They do not check the bounds, so pass `0 <= start <= end <= len(data)`.

## Seeds

- XXH32 uses the low 32 bits of the seed.
- XXH64 takes a seed from 0 to 2^63-1.

## Example

```tigr
from xxhash import u64_hex, xxh32, xxh32_range, xxh64, xxh64_low32, xxh64_range

def main() -> None:
    data: list[int] = []
    for ch in "xxabcxx":
        data.append(ord(ch))

    # hash only "abc", the elements 2, 3 and 4
    print(xxh32_range(data, 2, 5, 0))             # 852579327
    print(u64_hex(xxh64_range(data, 2, 5, 0)))    # 44bc2cf5ad770999
    print(xxh64_low32([97, 98, 99], 0))           # 2910259609

    # a different seed gives a different hash
    print(xxh32(data, 0) != xxh32(data, 1))       # True
    print(xxh64(data, 0) != xxh64(data, 1))       # True

main()
```

For data that does not arrive all at once, see [Streaming](streaming.md).
