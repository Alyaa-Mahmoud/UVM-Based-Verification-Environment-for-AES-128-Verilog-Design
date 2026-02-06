from Crypto.Cipher import AES

# Read input key and data from key.txt
with open('key.txt', 'r') as file:
    data_hex = file.readline().strip()  # Plaintext (hex)
    key_hex = file.readline().strip()   # Key (hex)

# Convert hex strings to bytes
data = bytes.fromhex(data_hex)
key = bytes.fromhex(key_hex)

# Create AES cipher in ECB mode
cipher = AES.new(key, AES.MODE_ECB)

# Encrypt the plaintext
ciphertext = cipher.encrypt(data)

# Write the ciphertext to output.txt
with open('output.txt', 'w') as file:
    file.write(ciphertext.hex())
