# Streaming

`Xxh32` and `Xxh64` hash data that arrives in pieces. The result equals the [one-shot](one-shot.md) hash of all the pieces joined.

| Method | `Xxh32` | `Xxh64` |
|---|---|---|
| `reset(seed: int) -> None` | start a new hash | start a new hash |
| `update(data: list[int], start: int, end: int) -> None` | add `data[start:end]` | add `data[start:end]` |
| `digest()` | returns `int` | returns `u64` |
| `digest_low32() -> int` | not available | the lowest 32 bits of the digest |

**Call `reset` before the first `update`, even when the seed is 0.** A new object is not ready to use: without `reset`, no error is raised and longer inputs give a wrong digest.

`digest` does not end the hash. You can call `update` again afterwards. Call `reset` to reuse the object for other data.

Seeds and input bytes follow the same rules as [one-shot hashing](one-shot.md#seeds).

## Example

```tigr
from xxhash import Xxh32, Xxh64, u64_hex, xxh32, xxh64

def main() -> None:
    data: list[int] = []
    for i in range(100):
        data.append(i)

    a: Xxh32 = Xxh32()
    a.reset(0)
    b: Xxh64 = Xxh64()
    b.reset(0)

    # feed the data in pieces of 7 bytes
    pos: int = 0
    while pos < len(data):
        end: int = pos + 7
        if end > len(data):
            end = len(data)
        a.update(data, pos, end)
        b.update(data, pos, end)
        pos = end

    print(a.digest() == xxh32(data, 0))                      # True
    print(u64_hex(b.digest()) == u64_hex(xxh64(data, 0)))    # True

    # hashing continues after digest()
    b.update([1, 2, 3], 0, 3)
    print(b.digest_low32())

main()
```
