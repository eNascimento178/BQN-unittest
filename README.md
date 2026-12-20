# BQN-unittest
small unit test framework for BQN

Adapted from J's `general/unittest` to be used in the exercism's BQN track

## Usage

```
bqn unittest.bqn tests/grains/grains_test.bqn
```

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

To run a file on its own, put `RunTests` before the list, as in `tests/alone_test.bqn`.

| Check | Passes if |
|---|---|
| `expected assert.ShouldEqual F x` | they match (`≡`) |
| `expected tolerance assert._shouldEqualWithin F x` | the numbers differ by `tolerance` at most |
| `F assert._shouldFailWith_ message x`, `w F assert._shouldFailWith_ message x` | the call gives an error with that message |
