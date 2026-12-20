# A test file that runs on its own: bqn alone_test.bqn. One test fails on purpose
⟨assert, RunSuite, Report⟩ ← •Import "../unittest.bqn"

suite ⇐ ⟨
  {
    description ⇐ "right"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual 2+2}
  }
  {
    description ⇐ "wrong"
    Test ⇐ {𝕊 ·: 5 assert.ShouldEqual 2+2}
  }
  {
    description ⇐ "error"
    Test ⇐ {𝕊 ·: {𝕊 ·: "error" ! 0} assert._shouldFailWith_ "error2" @}
  }
⟩

•Out Report RunSuite suite
