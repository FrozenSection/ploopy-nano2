#!/usr/bin/env python3

import argparse
import struct
from pathlib import Path


UF2_BLOCK_SIZE = 512
UF2_MAGIC_START0 = 0x0A324655
UF2_MAGIC_START1 = 0x9E5D5157
UF2_MAGIC_END = 0x0AB16F30
UF2_FLAG_FAMILY_ID_PRESENT = 0x00002000
RP2040_FAMILY_ID = 0xE48BFF56


def verify(path: Path) -> None:
    data = path.read_bytes()
    if not data or len(data) % UF2_BLOCK_SIZE:
        raise ValueError("file is empty or not a whole number of UF2 blocks")

    expected_blocks = len(data) // UF2_BLOCK_SIZE
    seen_blocks = set()
    target_addresses = []

    for offset in range(0, len(data), UF2_BLOCK_SIZE):
        block = data[offset : offset + UF2_BLOCK_SIZE]
        start0, start1, flags, target, payload_size, block_number, block_count, family = struct.unpack_from(
            "<IIIIIIII", block, 0
        )
        end_magic = struct.unpack_from("<I", block, UF2_BLOCK_SIZE - 4)[0]

        if start0 != UF2_MAGIC_START0 or start1 != UF2_MAGIC_START1 or end_magic != UF2_MAGIC_END:
            raise ValueError(f"invalid UF2 magic in block {block_number}")
        if not flags & UF2_FLAG_FAMILY_ID_PRESENT:
            raise ValueError(f"block {block_number} has no family ID")
        if family != RP2040_FAMILY_ID:
            raise ValueError(f"block {block_number} targets family 0x{family:08x}, not RP2040")
        if payload_size > 476:
            raise ValueError(f"block {block_number} payload is too large")
        if block_count != expected_blocks:
            raise ValueError(f"block {block_number} reports inconsistent block count")

        seen_blocks.add(block_number)
        target_addresses.append(target)

    if seen_blocks != set(range(expected_blocks)):
        raise ValueError("UF2 block numbering is incomplete or duplicated")

    print(
        f"{path.name}: valid RP2040 UF2, {expected_blocks} blocks, "
        f"target 0x{min(target_addresses):08x}"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description="Validate RP2040 UF2 structure.")
    parser.add_argument("files", nargs="+", type=Path)
    args = parser.parse_args()

    failed = False
    for path in args.files:
        try:
            verify(path)
        except (OSError, ValueError) as exc:
            failed = True
            print(f"{path.name}: INVALID: {exc}")

    if failed:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
