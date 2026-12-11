// Writes golden XXH32/XXH64 vectors: "len seed xxh32 xxh64" for the deterministic input
// data[i] = (i * 131 + i / 7) & 255.
use xxhash_rust::{xxh32::xxh32, xxh64::xxh64};

fn data(n: usize) -> Vec<u8> {
    (0..n).map(|i| ((i * 131 + i / 7) & 255) as u8).collect()
}

fn main() {
    let mut lens: Vec<usize> = (0..=130).collect();
    lens.extend([255, 256, 257, 1000, 4095, 4096, 65535, 70000]);
    for n in lens {
        let d = data(n);
        for seed in [0u32, 1, 0x9E37_79B1, 0x7FFF_FFFF] {
            println!("{} {} {} {}", n, seed, xxh32(&d, seed), xxh64(&d, seed as u64));
        }
    }
}
