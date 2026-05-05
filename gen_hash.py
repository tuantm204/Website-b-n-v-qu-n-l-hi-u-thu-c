#!/usr/bin/env python3
import subprocess

# Dùng Java để gen BCrypt hash
java_code = '''
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class GenHash {
    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String password = "123456";
        String hash = encoder.encode(password);
        System.out.println(hash);
    }
}
'''

# Hoặc dùng Python với bcrypt
try:
    import bcrypt
    password = "123456".encode('utf-8')
    salt = bcrypt.gensalt(rounds=10, prefix=b"2a")
    hashed = bcrypt.hashpw(password, salt)
    print("BCrypt hash cho password '123456':")
    print(hashed.decode('utf-8'))
    
    # Test verify
    test_hash = "$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy"
    if bcrypt.checkpw(password, test_hash.encode('utf-8')):
        print(f"\n✓ Hash hiện tại ĐÚNG: {test_hash}")
    else:
        print(f"\n✗ Hash hiện tại SAI: {test_hash}")
        
except ImportError:
    print("Cần cài đặt bcrypt: pip install bcrypt")
