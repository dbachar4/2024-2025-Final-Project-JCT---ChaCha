# -*- coding: utf-8 -*-
"""
Created on Sun Mar  9 22:05:57 2025

@author: dvirb
"""

import json
from base64 import b64decode
from binascii import unhexlify
from Crypto.Cipher import ChaCha20

# הכנסת הערכים ידנית
json_input = input("Enter JSON input (including nonce and ciphertext): ")
key_hex = input("Enter 32-byte key in hex (64 hex characters): ")
key = unhexlify(key_hex)

try:
    # פריסה של ה-JSON
    b64 = json.loads(json_input)
    nonce = b64decode(b64['nonce'])
    ciphertext = b64decode(b64['ciphertext'])

    # יצירת צופן לפענוח
    cipher = ChaCha20.new(key=key, nonce=nonce)
    plaintext = cipher.decrypt(ciphertext)
    
    print("The message was: " + plaintext.decode('utf-8'))
except (ValueError, KeyError):
    print("Incorrect decryption")
