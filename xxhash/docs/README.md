# tigr-xxhash documentation

- [One-shot hashing](one-shot.md): hash a whole byte list or a slice of it, seeds, hexadecimal output.
- [Streaming](streaming.md): hash data that arrives in pieces.

xxHash is a non-cryptographic hash. Do not use it for passwords, signatures, or to detect deliberate tampering.

[tigr-zstd](https://github.com/conkiubebong/tigr-zstd) uses `Xxh64` from this module for its content checksum.

## Platforms

The tests are run on Windows x64. Other targets have not been verified.

## Correctness

[The test program](../../tests/test_xxhash.tg) checks a few fixed vectors and 556 vectors generated with the Rust `xxhash-rust` crate, each one-shot and streamed in pieces of several sizes. These links work in the repository; the tests are not part of the installed package.

The implementation follows the public description of the algorithm at [Cyan4973/xxHash](https://github.com/Cyan4973/xxHash).

## Where the code is

The [module map](../MODULE_MAP.md) lists the public names and the source file.
