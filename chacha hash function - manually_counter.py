# -*- coding: utf-8 -*-
"""
Created on Wed Apr 23 12:26:45 2025

@author: dvirb
"""

import struct
import copy

def rotl32(v, n):
    return ((v << n) & 0xffffffff) | (v >> (32 - n))

def quarter_round(state, a, b, c, d):
    state[a] = (state[a] + state[b]) & 0xffffffff
    state[d] ^= state[a]
    state[d] = rotl32(state[d], 16)

    state[c] = (state[c] + state[d]) & 0xffffffff
    state[b] ^= state[c]
    state[b] = rotl32(state[b], 12)

    state[a] = (state[a] + state[b]) & 0xffffffff
    state[d] ^= state[a]
    state[d] = rotl32(state[d], 8)

    state[c] = (state[c] + state[d]) & 0xffffffff
    state[b] ^= state[c]
    state[b] = rotl32(state[b], 7)

def chacha20_block(state):
    working_state = copy.deepcopy(state)
    for _ in range(10):  # 20 rounds = 10 double rounds
        # Column rounds
        quarter_round(working_state, 0, 4, 8, 12)
        quarter_round(working_state, 1, 5, 9, 13)
        quarter_round(working_state, 2, 6, 10, 14)
        quarter_round(working_state, 3, 7, 11, 15)
        # Diagonal rounds
        quarter_round(working_state, 0, 5, 10, 15)
        quarter_round(working_state, 1, 6, 11, 12)
        quarter_round(working_state, 2, 7, 8, 13)
        quarter_round(working_state, 3, 4, 9, 14)
    
    for i in range(16):
        working_state[i] = (working_state[i] + state[i]) & 0xffffffff
    
    return b''.join(struct.pack('<I', word) for word in working_state)

def make_state(key: bytes, counter: int, nonce: bytes):
    assert len(key) == 32
    assert len(nonce) == 12
    constants = b"expand 32-byte k"

    state = list(struct.unpack('<4I', constants))
    state += list(struct.unpack('<8I', key))
    state.append(counter)
    state += list(struct.unpack('<3I', nonce))

    return state

# Example usage:
key = bytes.fromhex("00:01:02:03:04:05:06:07:08:09:0a:0b:0c:0d:0e:0f:10:11:12:13:14:15:16:17:18:19:1a:1b:1c:1d:1e:1f".replace(":", ""))
nonce = bytes.fromhex("00:00:00:09:00:00:00:4a:00:00:00:00".replace(":", ""))
#key = b"\x00" * 32
#nonce = b"\x00" * 12
counter = 1

state = make_state(key, counter, nonce)

print("Initial state:")
for i in range(4):
    print(" ".join(f"{word:08x}" for word in state[i*4:(i+1)*4]))

keystream_block = chacha20_block(state)
print("Keystream block (hex):", keystream_block.hex())
