module PasswordStorage : sig
  (** [hash_password password] returns the SHA-256 digest of [password] as hex.
      The digest has no salt, so the same password always gives the same hash.
      @param password The plain text password to hash
      @return The hex string of the SHA-256 digest *)
  val hash_password : string -> string

  (** [verify_password password hash] compares a plain text password against a stored hash.
      The function hashes [password] again and compares the result with [hash].
      @param password The plain text password to verify
      @param hash The stored password hash to check against
      @return true if the password matches the hash, false otherwise *)
  val verify_password : string -> string -> bool
end
