#!/usr/bin/env python3
import bcrypt

password = "123456".encode('utf-8')
salt = bcrypt.gensalt(rounds=10, prefix=b"2a")
hashed = bcrypt.hashpw(password, salt)
print(hashed.decode('utf-8'))
