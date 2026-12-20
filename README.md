# BQN-unittest
small unit test framework for BQN

Adapted from J's `general/unittest` to be used in the exercism's BQN track

## Usage

```
bqn unittest.bqn tests/grains/grains_test.bqn
bqn unittest.bqn --all tests/grains/grains_test.bqn       # runs the ignored tests too
```

The exit code is 1 if a test gives `fail` or `error`.

A test file ends with a list of tests. `Test` gives an outcome, from one of the checks in `assert`:

```
⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Square⟩ ← •Import "grains.bqn"

⟨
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

To run a file on its own, put `•Out Report RunSuite` before the list, as in `tests/alone_test.bqn`. `•Out Report 1 RunSuite` runs the ignored tests too. The exit code is then always 0.

| Check | Passes if |
|---|---|
| `expected assert.ShouldEqual F x` | they match (`≡`) |
| `expected tolerance assert._shouldEqualWithin F x` | the numbers differ by `tolerance` at most |
| `F assert._shouldFailWith_ message x`, `w F assert._shouldFailWith_ message x` | the call gives an error with that message |

## From BQN code

`RunSuite` gives the results of a list of tests, without printing or exiting. `1 RunSuite tests` runs the ignored tests too:

```
⟨RunSuite, Report⟩ ← •Import "unittest.bqn"
results ← RunSuite •Import "tests/grains/grains_test.bqn"
•Out Report results
```

The results are a list of `description‿outcome`. An outcome is `⟨"pass"⟩`, `⟨"ignored"⟩`, `"fail"‿expected‿got` or `"error"‿message`.
A file that shows its own report can't be used this way, because it doesn't end with a list of tests.
