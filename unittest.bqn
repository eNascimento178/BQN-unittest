# Minimal unit tests, in the style of F#. To run them: bqn unittest.bqn name_test.bqn
#
# A test file ends with a list of tests.
# A test is a namespace with the fields
#   description   a string
#   Test          a function that gives an outcome, from one of the checks in assert:
#                 4 assert.ShouldEqual Square 3
#   ignore        optional: 1 to skip the test, 0 to run it. Anything else is an error

⟨assert, RunTests⟩⇐          # for the test files
⟨RunTest, Report⟩ ⇐           # for tests/unittest_test.bqn

# ---- Helpers ----

Repr ← •Repr⎊•Fmt                       # •Repr gives an error on functions and namespaces
Text ← {∧´2=•Type¨⥊𝕩 ? ⥊𝕩 ; Repr 𝕩}     # `!` accepts any value as its message

# ---- Domain ----

# The outcome of a test, made to work like a poor man's DU (Describe refuses anything else)
# | pass         Test ran, and the check was right
# | fail         Test ran, and the check was wrong
# | ignored      Test did not run, because of the ignore flag
# | error        Test did not give an outcome, eg the solution threw an error
pass    ← ⟨"pass"⟩
ignored ← ⟨"ignored"⟩
Fail    ← {expected 𝕊 got: "fail"‿expected‿got}
Error   ← {𝕊 message: "error"‿message}

# Outcome -> status‿message
Describe ← {
  𝕊 ⟨"pass"⟩: "pass"‿"" ;
  𝕊 ⟨"ignored"⟩: "ignored"‿"" ;
  𝕊 "fail"‿expected‿got: "fail"‿(∾⟨"expected ",Repr expected,", got ",Repr got⟩) ;
  𝕊 "error"‿message: "error"‿(Text message)
}

# ---- Assert ----

# The checks. Each gives an outcome. The expected value is on the left
assert ← {
  # expected assert.ShouldEqual F x
  ShouldEqual ⇐ {𝕨≡𝕩 ? pass ; 𝕨 Fail 𝕩}

  # expected tolerance assert._shouldEqualWithin F x, for numbers or arrays of numbers
  _shouldEqualWithin ⇐ {
    expected tolerance _𝕣 got:
    Close ← {𝕨≡○≢𝕩 ? ∧´⥊tolerance≥|𝕨-𝕩 ; 0}⎊0     # something that is not a number is not close
    {expected Close got ? pass ; (∾⟨Repr expected," ± ",Repr tolerance⟩) Fail got}
  }

  # F assert._shouldFailWith_ message x, or w F assert._shouldFailWith_ message x:
  _shouldFailWith_ ⇐ {
    message ← 𝕘
    𝕨 (message Fail 𝔽)⎊{message ShouldEqual •CurrentError 𝕩} 𝕩
  }
}

# ---- Run ----

# Test -> description‿outcome
RunTest ← {𝕊 test:
  Run     ← {𝕊 ·: test.Test @}⎊{𝕊 ·: Error •CurrentError @}
  Valid   ← {Describe 𝕩 ⋄ 𝕩}⎊(Error "Test has to give an outcome, from one of the checks in assert")
  ignore  ← {𝕩.ignore}⎊0 test
  outcome ← {
    ignore≡1 ? ignored ;
    ignore≢0 ? Error "ignore has to be a boolean value" ;
    Valid Run @
  }
  ⟨{𝕩.description}⎊"no description" test, outcome⟩
}

# Results -> text: one line for each test and one for each message, and the totals
Report ← {𝕊 results:
  lf      ← @+10
  width   ← 3+⌈´≠∘⊑¨results
  lines   ← {𝕊 description‿outcome:
    status‿message ← Describe outcome
    ∾⟨description,' '∾(width-≠description)⥊'.'," ",status,lf,{0=≠message ? "" ; ∾⟨"  ",message,lf⟩}⟩
  }¨results
  statuses ← {𝕊 description‿outcome: ⊑Describe outcome}¨results
  Count    ← {(•Fmt +´𝕩⊸≡¨statuses)∾" "∾𝕩}
  ∾lines∾⟨Count "pass",", ",Count "fail",", ",Count "error",", ",Count "ignored",lf⟩
}

# Shows the report and exits, with 1 if a test gives fail or error
RunTests ← {𝕊 suite:
  "no tests found" ! 0<≠⥊suite
  results ← RunTest¨⥊suite
  •Out Report results
  •Exit ∨´{𝕊 description‿outcome: ∨´(⊑outcome)⊸≡¨"fail"‿"error"}¨results
}

# bqn unittest.bqn path. The path is relative to the current directory
{
  0=≠•args ? @ ;
  "usage: bqn unittest.bqn path" ! 1=≠•args
  path ← ⊑•args
  RunTests •Import {'/'=⊑path ? path ; •wdpath∾"/"∾path}
}
