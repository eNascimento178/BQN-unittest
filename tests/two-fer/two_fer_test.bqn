⟨Two_fer⟩ ← •Import "two_fer.bqn"

⟨
  {
    description ⇐ "no name given"
    expected ⇐ "One for you, one for me."
    Test ⇐ {𝕊 ·: Two_fer @}
  }
  {
    description ⇐ "a name given"
    expected ⇐ "One for Alice, one for me."
    Test ⇐ {𝕊 ·: Two_fer "Alice"}
  }
  {
    description ⇐ "another name given"
    expected ⇐ "One for Bob, one for me."
    Test ⇐ {𝕊 ·: Two_fer "Bob"}
  }
⟩
