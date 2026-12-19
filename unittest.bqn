# Minimal unit tests, in the style of J. To run them: bqn unittest.bqn name_test.bqn
#
# A test file ends with a list of tests. 
# A test is a namespace with the fields
#   description   a string
#   Test          a function that gives 1 if the solution is right, such as: 4 ≡ Square 3
#                 For several conditions, a list: the report shows which of them are 0
#   error         optional: the message of the error that Test has to give
#   ignore        optional: 1 to skip the test

# TODO ⟨RunTests⟩       ⇐           # for a test file that runs on its own
⟨RunTest, Report⟩⇐           # for unittest_test.bqn

# The outcome of a test made to woek like a poor man's DU (Describe refuses anything else)
# | pass         Test run, comparison returns 1
# | fail         Test run, comparison returns 0
# | ignored      Test did not run, because of ignore flag
# | error        Test did not run for any other reason, eg the solution thown an error
pass    ← ⟨"pass"⟩
ignored ← ⟨"ignored"⟩
Fail    ← {expected 𝕊 got: "fail"‿expected‿got}
Error   ← {𝕊 message: "error"‿message}

Repr ← •Repr⎊•Fmt            # •Repr gives an error on functions and namespaces
Text ← {∧´2=•Type¨⥊𝕩 ? ⥊𝕩 ; Repr 𝕩}     # `!` accepts any value as its message
Compare ← {𝕨≡𝕩 ? pass ; 𝕨 Fail 𝕩}

# All the conditions have to be 1, and there has to be at least one
AllOnes ← {0=≠⥊𝕩 ? 1 Fail 𝕩 ; (𝕩=𝕩) Compare 𝕩}


# Outcome -> status‿message
Describe ← {
  𝕊 ⟨"pass"⟩: "pass"‿"" ;
  𝕊 ⟨"ignored"⟩: "ignored"‿"" ;
  𝕊 "fail"‿expected‿got: "fail"‿(∾⟨"expected ",Repr expected,", got ",Repr got⟩) ;
  𝕊 "error"‿message: "error"‿(Text message)
}



# Test -> description‿outcome
RunTest ← {𝕊 test:
  Conditions ← {𝕊 ·: AllOnes test.Test @}⎊{𝕊 ·: Error •CurrentError @}
  Throws     ← {𝕊 ·: test.error Fail test.Test @}⎊{𝕊 ·: test.error Compare •CurrentError @}
  outcome    ← {
    {0≢𝕩.ignore}⎊0 test        ? ignored  ;
    {𝕩 •ns.Has "error"}⎊0 test ? Throws @ ;
    Conditions @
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
  "there are no tests" ! 0<≠⥊suite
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
