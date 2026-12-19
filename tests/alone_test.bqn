# A test file that runs on its own: bqn alone_test.bqn. One test fails on purpose
⟨RunTests⟩ ← •Import "../unittest.bqn"

RunTests ⟨
  {
    description ⇐ "right"
    Test ⇐ {𝕊 ·: 4 ≡ 2+2}
  }
  {
    description ⇐ "wrong"
    Test ⇐ {𝕊 ·: 5 ≡ 2+2}
  }
⟩
