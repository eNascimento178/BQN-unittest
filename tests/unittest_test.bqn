# Tests of the framework itself: bqn unittest.bqn tests/unittest_test.bqn
⟨assert, RunTest, RunSuite, Report⟩ ← •Import "../unittest.bqn"

pass ← ⟨"pass"⟩
Half ← {"not an even number" ! 0=2|𝕩 ⋄ 𝕩÷2}
Outcome ← {1⊑RunTest 𝕩}

suite ⇐ ⟨
  {
    description ⇐ "ShouldEqual gives pass"
    Test ⇐ {𝕊 ·: pass assert.ShouldEqual 4 assert.ShouldEqual 2+2}
  }
  {
    description ⇐ "ShouldEqual gives fail, with both values"
    Test ⇐ {𝕊 ·: "fail"‿5‿4 assert.ShouldEqual 5 assert.ShouldEqual 2+2}
  }
  {
    description ⇐ "_shouldEqualWithin accepts the tolerance"
    Test ⇐ {𝕊 ·: pass assert.ShouldEqual 3‿4 0.5 assert._shouldEqualWithin 3.5‿4}
  }
  {
    description ⇐ "_shouldEqualWithin refuses more than the tolerance"
    Test ⇐ {𝕊 ·: "fail"‿"3 ± 0.5"‿4 assert.ShouldEqual 3 0.5 assert._shouldEqualWithin 4}
  }
  {
    description ⇐ "_shouldEqualWithin refuses another shape"
    Test ⇐ {𝕊 ·: "fail" assert.ShouldEqual ⊑3 0.5 assert._shouldEqualWithin 3‿3}
  }
  {
    description ⇐ "_shouldEqualWithin refuses something that is not a number"
    Test ⇐ {𝕊 ·: "fail" assert.ShouldEqual ⊑3 0.5 assert._shouldEqualWithin 'a'}
  }
  {
    description ⇐ "_shouldFailWith_ accepts the same message"
    Test ⇐ {𝕊 ·: pass assert.ShouldEqual Half assert._shouldFailWith_ "not an even number" 3}
  }
  {
    description ⇐ "_shouldFailWith_ accepts the same message with two arguments"
    Test ⇐ {𝕊 ·: pass assert.ShouldEqual 1 {"oops"!𝕨=𝕩} assert._shouldFailWith_ "oops" 2}
  }
  {
    description ⇐ "_shouldFailWith_ refuses another message"
    Test ⇐ {𝕊 ·: "fail"‿"oops"‿"not an even number" assert.ShouldEqual Half assert._shouldFailWith_ "oops" 3}
  }
  {
    description ⇐ "_shouldFailWith_ refuses a result"
    Test ⇐ {𝕊 ·: "fail"‿"oops"‿2 assert.ShouldEqual Half assert._shouldFailWith_ "oops" 4}
  }
  {
    description ⇐ "an error in the solution gives error"
    Test ⇐ {𝕊 ·: "error"‿"not an even number" assert.ShouldEqual Outcome {description⇐"", Test⇐{𝕊 ·: 1 assert.ShouldEqual Half 3}}}
  }
  {
    description ⇐ "a Test without an outcome gives error"
    Test ⇐ {𝕊 ·: "error" assert.ShouldEqual ⊑Outcome {description⇐"", Test⇐{𝕊 ·: 1}}}
  }
  {
    description ⇐ "ignore 1 skips the test"
    Test ⇐ {𝕊 ·: ⟨"ignored"⟩ assert.ShouldEqual Outcome {description⇐"", ignore⇐1, Test⇐{𝕊 ·: ! 0}}}
  }
  {
    description ⇐ "with 1 on the left, RunTest runs an ignored test"
    Test ⇐ {𝕊 ·: ""‿pass assert.ShouldEqual 1 RunTest {description⇐"", ignore⇐1, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}}
  }
  {
    description ⇐ "with 1 on the left, RunTest still refuses any other ignore"
    Test ⇐ {𝕊 ·: "error" assert.ShouldEqual ⊑1⊑1 RunTest {description⇐"", ignore⇐2, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}}
  }
  {
    description ⇐ "ignore 0 runs the test"
    Test ⇐ {𝕊 ·: pass assert.ShouldEqual Outcome {description⇐"", ignore⇐0, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}}
  }
  {
    description ⇐ "any other ignore gives error"
    Run ← {𝕊 value: ⊑Outcome {description⇐"", ignore⇐value, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}}
    Test ⇐ {𝕊 ·: ⟨"error","error"⟩ assert.ShouldEqual Run¨2‿"yes"}
  }
  {
    description ⇐ "RunSuite gives the results of every test"
    suite ⇐ ⟨
      {description⇐"a", Test⇐{𝕊 ·: 1 assert.ShouldEqual 2}}
      {description⇐"b", ignore⇐1, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}
    ⟩
    Test ⇐ {𝕊 ·: ⟨"a"‿("fail"‿1‿2), "b"‿⟨"ignored"⟩⟩ assert.ShouldEqual RunSuite suite}
  }
  {
    description ⇐ "with 1 on the left, RunSuite runs the ignored tests"
    suite ⇐ ⟨{description⇐"b", ignore⇐1, Test⇐{𝕊 ·: 1 assert.ShouldEqual 1}}⟩
    Test ⇐ {𝕊 ·: ⟨"b"‿pass⟩ assert.ShouldEqual 1 RunSuite suite}
  }
  {
    description ⇐ "RunSuite refuses an empty list"
    Test ⇐ {𝕊 ·: RunSuite assert._shouldFailWith_ "no tests found" ⟨⟩}
  }
  {
    description ⇐ "RunSuite refuses something that is not a list of tests"
    Test ⇐ {𝕊 ·: RunSuite assert._shouldFailWith_ "a suite has to be a list of tests" "abc"}
  }
  {
    description ⇐ "Report shows a table in several lines"
    expected ⇐ ∾(∾⟜(@+10))¨⟨
      "a ... fail"
      "  expected"
      "    ┌─     "
      "    ╵ 0 1  "
      "      2 3  "
      "          ┘"
      "  got"
      "    5"
      "0 pass, 1 fail, 0 error, 0 ignored"
    ⟩
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Report ⟨"a"‿("fail"‿(2‿2⥊↕4)‿5)⟩}
  }
  {
    description ⇐ "Report shows every outcome"
    expected ⇐ ∾(∾⟜(@+10))¨⟨
      "a ... pass", "b ... fail", "  expected 1, got 2", "c ... error", "  oops", "d ... ignored"
      "1 pass, 1 fail, 1 error, 1 ignored"
    ⟩
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Report ⟨"a"‿pass, "b"‿("fail"‿1‿2), "c"‿("error"‿"oops"), "d"‿⟨"ignored"⟩⟩}
  }
⟩
