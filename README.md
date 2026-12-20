# BQN-unittest
small unit test framework for BQN

Adapted from J's `general/unittest` to be used in the exercism's BQN track

## Usage

```
bqn unittest.bqn tests/grains/grains_test.bqn
bqn unittest.bqn --all tests/grains/grains_test.bqn       # runs the ignored tests too
```

The exit code is 1 if a test gives `fail` or `error`.

If the expected value or the result is a table, the report shows both as `•Fmt` does:

```
tick ... fail
  expected
    ┌─     
    ╵ 0 1  
      1 0  
          ┘
  got
    ┌─     
    ╵ 0 1  
      0 0  
          ┘
```

`sh tests/run.sh` runs all the tests of this repository.

A test file exports a list of tests, with the name `suite`. `Test` gives an outcome, from one of the checks in `assert`:

```
⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Square⟩ ← •Import "grains.bqn"

suite ⇐ ⟨
  {
    description ⇐ "grains on square 3"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Square 3}
  }
  {
    description ⇐ "square 0 is invalid"
    Test ⇐ {𝕊 ·: Square assert._shouldFailWith_ "square must be between 1 and 64" 0}
  }
⟩
```

`ignore ⇐ 1` skips the test. With `0`, or without `ignore`, the test runs. Any other value gives `error`.

To run a file on its own, put `•Out Report RunSuite suite` at the end, as in `tests/alone_test.bqn`. `•Out Report 1 RunSuite suite` runs the ignored tests too. The exit code is then always 0.

| Check | Passes if |
|---|---|
| `expected assert.ShouldEqual F x` | they match (`≡`) |
| `expected tolerance assert._shouldEqualWithin F x` | the numbers differ by `tolerance` at most |
| `F assert._shouldFailWith_ message x`, `w F assert._shouldFailWith_ message x` | the call gives an error with that message |

## From BQN code

`RunSuite` gives the results of a list of tests, without printing or exiting. `1 RunSuite suite` runs the ignored tests too:

```
⟨RunSuite, Report⟩ ← •Import "unittest.bqn"
⟨suite⟩ ← •Import "tests/grains/grains_test.bqn"
results ← RunSuite suite
•Out Report results
```

The results are a list of `description‿outcome`. An outcome is `⟨"pass"⟩`, `⟨"ignored"⟩`, `"fail"‿expected‿got` or `"error"‿message`.
A file that shows its own report can be used too, but importing it shows that report.
