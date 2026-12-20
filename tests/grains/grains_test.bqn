⟨Square, Total⟩ ← •Import "grains.bqn"

⟨
  {
    description ⇐ "grains on square 1"
    expected ⇐ 1
    Test ⇐ {𝕊 ·: Square 1}
  }
  {
    description ⇐ "grains on square 2"
    expected ⇐ 2
    Test ⇐ {𝕊 ·: Square 2}
  }
  {
    description ⇐ "grains on square 3"
    expected ⇐ 4
    Test ⇐ {𝕊 ·: Square 3}
  }
  {
    description ⇐ "grains on square 4"
    expected ⇐ 8
    Test ⇐ {𝕊 ·: Square 4}
  }
  {
    description ⇐ "grains on square 16"
    expected ⇐ 32768
    Test ⇐ {𝕊 ·: Square 16}
  }
  {
    description ⇐ "grains on square 32"
    expected ⇐ 2147483648
    Test ⇐ {𝕊 ·: Square 32}
  }
  {
    description ⇐ "grains on square 64"
    expected ⇐ 9.223372036854776e18
    Test ⇐ {𝕊 ·: Square 64}
  }
  {
    description ⇐ "square 0 is invalid"
    error ⇐ "square must be between 1 and 64"
    Test ⇐ {𝕊 ·: Square 0}
  }
  {
    description ⇐ "negative square is invalid"
    error ⇐ "square must be between 1 and 64"
    Test ⇐ {𝕊 ·: Square ¯1}
  }
  {
    description ⇐ "square greater than 64 is invalid"
    error ⇐ "square must be between 1 and 64"
    Test ⇐ {𝕊 ·: Square 65}
  }
  {
    description ⇐ "returns the total number of grains on the board"
    expected ⇐ 1.8446744073709552e19
    Test ⇐ {𝕊 ·: Total @}
  }
⟩
