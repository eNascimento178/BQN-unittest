⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Spiral_matrix⟩ ← •Import "spiral_matrix.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty spiral"
    expected ⇐ 0‿0⥊0
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 0}
  }
  {
    description ⇐ "trivial spiral"
    expected ⇐ [⟨1⟩]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 1}
  }
  {
    description ⇐ "spiral of size 2"
    expected ⇐ [
      1‿2
      4‿3
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 2}
  }
  {
    description ⇐ "spiral of size 3"
    expected ⇐ [
      1‿2‿3
      8‿9‿4
      7‿6‿5
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 3}
  }
  {
    description ⇐ "spiral of size 4"
    expected ⇐ [
      1‿2‿3‿4
      12‿13‿14‿5
      11‿16‿15‿6
      10‿9‿8‿7
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 4}
  }
  {
    description ⇐ "spiral of size 5"
    expected ⇐ [
      1‿2‿3‿4‿5
      16‿17‿18‿19‿6
      15‿24‿25‿20‿7
      14‿23‿22‿21‿8
      13‿12‿11‿10‿9
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Spiral_matrix 5}
  }
⟩
