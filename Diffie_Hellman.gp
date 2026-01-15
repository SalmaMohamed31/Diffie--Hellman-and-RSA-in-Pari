/*
Diffie-Hellman Key Exchange Algorithm
*/


/*1. Generate large safe prime p*/
\\ First, let's create a function to check safe primes
is_safe_prime(p) = { if(!isprime(p), return(0)); q = (p - 1) / 2; return(isprime(q)); }

\\Generate a safe prime 
bits = 256;p = 0; q = 0; attempts = 0; while(attempts < 100000, attempts++; q = nextprime(random(2^(bits-1)) + 2^(bits-2)); p = 2*q + 1; if(isprime(p), break));

\\ Display the safe prime we found
print("Safe prime p = ", p)


\\ Verify (p-1)/2 is also prime
print("Is (p-1)/2 prime? ", isprime((p-1)/2))

/*2. Find generator g for multiplicative group*/
\\ Find a generator for our group
g = 0; for(i=3, p-2, if(Mod(i,p)^2 != 1 && Mod(i,p)^((p-1)/2) != 1, g = i; break));

\\ Display the generator
print("Generator g = ", g)

\\ Verify it's a valid generator
print("g^1 mod p = ", lift(Mod(g,p)^1))
print("g^((p-1)/2) mod p = ", lift(Mod(g,p)^((p-1)/2))," (should not be 1)")
print("g^(p-1) mod p = ", lift(Mod(g,p)^(p-1)), " (should be 1)")


/*3. Simulate two-party key exchange (A and B)*/
\\ Alice chooses a private key
alice_private = random(p-2) + 1
print("Alice's private key a = ", alice_private)
\\ Alice computes her public key
A = lift(Mod(g, p)^alice_private)
print("Alice's public key A = g^a mod p = ", A)
print("Alice sends A = ", A, " to Bob publicly")

\\ Bob chooses a private key
bob_private = random(p-2) + 1
print("Bob's private key b = ", bob_private)
\\ Bob computes his public key
B = lift(Mod(g, p)^bob_private)
print("Bob's public key B = g^b mod p = ", B)
print("Bob sends B = ", B, " to Alice publicly")

/*4. Verify shared secret consistency*/

\\ Alice computes shared secret using Bob's public key
secret_alice = lift(Mod(B, p)^alice_private)
print("Alice computes: K_A = B^a mod p = ", secret_alice)
\\ Bob computes shared secret using Alice's public key
secret_bob = lift(Mod(A, p)^bob_private)
print("Bob computes: K_B = A^b mod p = ", secret_bob)



\\ Check if both secrets match
print("Alice's secret: ", secret_alice)
print("Bob's secret: ", secret_bob)
if(secret_alice == secret_bob, print("SUCCESS! Shared secrets match!"), print("FAILED! Secrets don't match!"))