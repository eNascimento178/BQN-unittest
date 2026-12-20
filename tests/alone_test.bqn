# A test file that runs on its own: bqn alone_test.bqn. Two tests fail on purpose
⟨RunSuite, Report⟩ ← •Import "../unittest.bqn"

•Out Report RunSuite ⟨
  {
    description ⇐ "right"
    expected ⇐ 4
    Test ⇐ {𝕊 ·: 2+2}
  }
  {
    description ⇐ "wrong"
    expected ⇐ 5
    Test ⇐ {𝕊 ·: 2+2}
  }
  {
    description ⇐ "error"
    error ⇐ "error2"
    Test ⇐ {𝕊 ·: "error" ! 0}
  }
⟩
