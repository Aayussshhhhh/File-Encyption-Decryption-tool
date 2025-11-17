File Encryption/Decryption Tool

A simple UNIX-based project that encrypts and decrypts text files using a basic XOR algorithm.
This tool transforms any text file (e.g., hello.txt) into an encrypted file (hello.txt.enc) that can only be decrypted using the correct password.


Features

✔ Encrypt any text file using a password
✔ Decrypt only with the correct password
✔ Lightweight (pure Bash, no external dependencies)
✔ Produces .enc and .dec output files
✔ Easy to understand and modify

Project Structure
encrypt.sh   # Encrypts a text file
decrypt.sh   # Decrypts an encrypted file
README.md    # Project documentation

How It Works

The tool uses a simple XOR algorithm:

Each character in the file is XOR-ed with characters from the password.

The encrypted output is saved as numbers (e.g., 072084091...).

Decryption XORs the numbers again with the same password to restore the text.

This means:

EncryptedFile = XOR(Text, Password)
DecryptedFile = XOR(EncryptedFile, Password)

How to Use
1. Make the scripts executable
chmod +x encrypt.sh decrypt.sh

2. Encrypt a file
./encrypt.sh <filename> <password>


Example:

./encrypt.sh hello.txt mypass


Creates:

hello.txt.enc

3. Decrypt a file
./decrypt.sh <encryptedfile> <password>


Example:

./decrypt.sh hello.txt.enc mypass


Creates:

hello.txt.enc.dec

Example

Input: hello.txt

Hello World


Encrypted: hello.txt.enc

080027091142...


Decrypted: hello.txt.enc.dec

Hello World

Notes

Passwords are case-sensitive.

Using the wrong password will create unreadable output.

Script accepts any text file.

License

Free to use for learning or small projects. No restrictions.
