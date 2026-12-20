⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Square, Total⟩ ← •Import "grains.bqn"

suite ⇐ ⟨
  {
    description ⇐ "grains on square 1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Square 1}
  }
  {
    description ⇐ "grains on square 2"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Square 2}
  }
  {
    description ⇐ "grains on square 3"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Square 3}
  }
  {
    description ⇐ "grains on square 4"
    Test ⇐ {𝕊 ·: 8 assert.ShouldEqual Square 4}
  }
  {
    description ⇐ "grains on square 16"
    Test ⇐ {𝕊 ·: 32768 assert.ShouldEqual Square 16}
  }
  {
    description ⇐ "grains on square 32"
    Test ⇐ {𝕊 ·: 2147483648 assert.ShouldEqual Square 32}
  }
  {
    description ⇐ "grains on square 64"
    Test ⇐ {𝕊 ·: 9.223372036854776e18 assert.ShouldEqual Square 64}
  }
  {
    description ⇐ "square 0 is invalid"
    Test ⇐ {𝕊 ·: Square assert._shouldFailWith_ "square must be between 1 and 64" 0}
  }
  {
    description ⇐ "negative square is invalid"
    Test ⇐ {𝕊 ·: Square assert._shouldFailWith_ "square must be between 1 and 64" ¯1}
  }
  {
    description ⇐ "square greater than 64 is invalid"
    Test ⇐ {𝕊 ·: Square assert._shouldFailWith_ "square must be between 1 and 64" 65}
  }
  {
    description ⇐ "returns the total number of grains on the board"
    Test ⇐ {𝕊 ·: 1.8446744073709552e19 assert.ShouldEqual Total @}
  }
⟩
