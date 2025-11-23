# -*- coding: utf-8 -*-
"""
Created on Mon Apr  7 12:08:21 2025

@author: dvir bachar
"""

############################hash#######################
import json
from base64 import b64encode
from base64 import b64decode
from Crypto.Cipher import ChaCha20
from Crypto.Random import get_random_bytes

plaintext = b"\x00" * 64 #if we do XOR with zeros we get the keystream
key = b"\x00" * 32 #define the key as 32bytes zeros
nonce = b"\x00" * 12 #defin the nonce as 12bytes zeros
#the counter is automatically will be *1*
cipher = ChaCha20.new(key=key, nonce=nonce) #create an encription object named "cipher", the nonce is define in it. 
keystream = cipher.encrypt(plaintext) #the encription operation.
print(keystream.hex())