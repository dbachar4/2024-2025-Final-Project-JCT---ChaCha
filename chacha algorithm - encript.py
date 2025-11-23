# -*- coding: utf-8 -*-
"""
Created on Fri Mar  7 10:57:29 2025

@author: dvirb
"""
import json
from base64 import b64encode
from Crypto.Cipher import ChaCha20
from binascii import unhexlify

# הכנסת ערכים ידנית
plaintext = input("Enter plaintext: ").encode('utf-8')

# הכנסת מפתח (32 בתים = 64 תווים הקסדצימליים)
key_hex = input("Enter 32-byte key in hex (64 hex characters): ")
key = unhexlify(key_hex)

# הכנסת nonce (12 בתים = 24 תווים הקסדצימליים)
nonce_hex = input("Enter 12-byte nonce in hex (24 hex characters): ")
nonce = unhexlify(nonce_hex)

# יצירת צופן עם key ו-nonce
cipher = ChaCha20.new(key=key, nonce=nonce)
ciphertext = cipher.encrypt(plaintext)

# קידוד לתצורת Base64 לפלט נוח יותר
nonce_b64 = b64encode(nonce).decode('utf-8')
ct_b64 = b64encode(ciphertext).decode('utf-8')

# הדפסת התוצאה בפורמט JSON
result = json.dumps({'nonce': nonce_b64, 'ciphertext': ct_b64})
print(result)
