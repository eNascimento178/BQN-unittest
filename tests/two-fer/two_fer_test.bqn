⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Two_fer⟩ ← •Import "two_fer.bqn"

suite ⇐ ⟨
  {
    description ⇐ "no name given"
    Test ⇐ {𝕊 ·: "One for you, one for me." assert.ShouldEqual Two_fer @}
  }
  {
    description ⇐ "a name given"
    Test ⇐ {𝕊 ·: "One for Alice, one for me." assert.ShouldEqual Two_fer "Alice"}
  }
  {
    description ⇐ "another name given"
    Test ⇐ {𝕊 ·: "One for Bob, one for me." assert.ShouldEqual Two_fer "Bob"}
  }
⟩
