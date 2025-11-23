# -*- coding: utf-8 -*-
"""
Created on Tue Apr 29 17:12:07 2025

@author: dvirb
"""

from Crypto.Cipher import ChaCha20
from Crypto.Random import get_random_bytes

def to_hex_LE(b: bytes, word_size: int = 4) -> str: #recive 'bytes' and return 'str'
    #convert each words to 'Littel Endian', then to HEX base and then uppercase.
    return ''.join(b[i:i+word_size][::-1].hex().upper() for i in range(0, len(b), word_size))


vectors = [] #list of vectors that the final file will contain 

for i in range(10):
    key = get_random_bytes(32) #key = b"\x00" * 32
    nonce = get_random_bytes(12) #nonce = b"\x00" * 12
    plaintext = get_random_bytes(64) #plaintext = b"\x00" * 64 
    counter = b"\x00" * 4

    cipher = ChaCha20.new(key=key, nonce=nonce)
    ciphertext = cipher.encrypt(plaintext)

    #now we build each line from our data using to_hex_LE function:
    line = f"{to_hex_LE(key)} {to_hex_LE(plaintext)} {to_hex_LE(nonce)} {to_hex_LE(counter)} {to_hex_LE(ciphertext)}"
    vectors.append(line)

# כתיבה לקובץ
with open("test_vectors.txt", "w") as f:
    for line in vectors:
        f.write(line + "\n")
