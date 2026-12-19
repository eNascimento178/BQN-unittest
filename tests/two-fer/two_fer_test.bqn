⟨Two_fer⟩ ← •Import "two_fer.bqn"

⟨
  {
    description ⇐ "no name given"
    Test ⇐ {𝕊 ·: "One for you, one for me." ≡ Two_fer @}
  }
  {
    description ⇐ "a name given"
    Test ⇐ {𝕊 ·: "One for Alice, one for me." ≡ Two_fer "Alice"}
  }
  {
    description ⇐ "another name given"
    Test ⇐ {𝕊 ·: "One for Bob, one for me." ≡ Two_fer "Bob"}
  }
⟩
