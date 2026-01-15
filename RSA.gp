/*
RSA
*/

/*1. Generate two large safe primes p and q*/
\\ First, let's create a function to check safe primes
is_safe_prime(s) = { if(!isprime(s), return(0)); s2 = (s - 1) / 2; return(isprime(s2)); }

\\Generate a safe prime p 
bits = 256;p = 0; q1 = 0; attempts = 0; while(attempts < 100000, attempts++; q1 = nextprime(random(2^(bits-1)) + 2^(bits-2)); p = 2*q1 + 1; if(isprime(p), break));
\\ Display the safe prime we found
print("Safe prime p = ", p)

\\Generate a safe prime q 
bits = 256;q = 0; q2 = 0; attempts = 0; while(attempts < 100000, attempts++; q2 = nextprime(random(2^(bits-1)) + 2^(bits-2)); q = 2*q2 + 1; if(isprime(q)&& q != p, break));
\\ Display the safe prime we found
print("Safe prime q = ", q)


/*2. Find generator N*/
\\ Compute the modulus N
N = p * q
print("N = p * q = ", N)
print("N has ", length(digits(N)), " digits")

/*3. Find phi=(p-1)(q-1)*/
\\ Compute Euler's totient function
phi = (p - 1) * (q - 1)
print("Euler's totient Phi(N) = (p-1)(q-1) = ", phi)

\\ Choose public exponent e (commonly 65537 or 3)
e = 65537
\\ Check if e is coprime to phi
if(gcd(e, phi) != 1, e = 3; print("Using e = 3 instead"))
print("Public exponent e = ", e)
print("Verification: gcd(e, Phi(N)) = ", gcd(e, phi), " (must be 1)")

\\ Compute private exponent d
d = lift(Mod(1/e, phi))
print("Private exponent d = ", d)
print("Verification: (e * d) mod Phi(N) = ", lift(Mod(e*d, phi)), " (should be 1)")


\\ Display the complete keys
print("\n=== RSA KEYS GENERATED ===")
print("PUBLIC KEY: (N=", N, ", e=", e, ")")
print("PRIVATE KEY: (N=", N, ", d=", d, ")")

/*4. Encrypt a message m to produce the cipher text c*/
\\ Choose a message (number)
m = 12345
print("Original message m = ", m)

\\ Make sure message is less than N
if(m >= N, print("ERROR: Message too large!"); m = 0)

\\ Encrypt: c = m^e mod N
c = lift(Mod(m, N)^e)
print("Ciphertext c = m^e mod N = ", c)


/*5. Decrypt the cipher text to produce the message m*/
\\ Decrypt: m_decrypted = c^d mod N
m_decrypted = lift(Mod(c, N)^d)
print("Decrypted message = c^d mod N = ", m_decrypted)

\\ Verify decryption worked
if(m == m_decrypted, print("SUCCESS! Message recovered correctly!"), print("FAILED! Decryption error!"))



\\ Define a text message
text = "hello"
print("Original text: ", text)

\\ Convert text to ASCII values
ascii_values = Vecsmall(text)
print("ASCII values: ", ascii_values)

\\ Encrypt each character (ASCII value)
encrypted = vector(length(ascii_values))
for(i=1, length(ascii_values), encrypted[i] = lift(Mod(ascii_values[i],N)^e))
print("Encrypted blocks: ", encrypted)

\\ Decrypt each block 
decrypted_ascii = vector(length(encrypted)) 
for(i=1, length(encrypted), decrypted_ascii[i] = lift(Mod(encrypted[i], N)^d)) 
print("Decrypted ASCII values: ", decrypted_ascii) 
\\ Convert ASCII back to text 
decrypted_text = Strchr(decrypted_ascii) 
print("Decrypted text: ", decrypted_text) 

\\ Verify text recovery
if(text == decrypted_text, print("SUCCESS! Text recovered correctly!"), print("FAILED! Text decryption error!"))