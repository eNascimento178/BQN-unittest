⟨Distance⟩ ← •Import "hamming.bqn"

⟨
  {
    description ⇐ "empty strands"
    Test ⇐ {𝕊 ·: 0 ≡ "" Distance ""}
  }
  {
    description ⇐ "single letter identical strands"
    Test ⇐ {𝕊 ·: 0 ≡ "A" Distance "A"}
  }
  {
    description ⇐ "single letter different strands"
    Test ⇐ {𝕊 ·: 1 ≡ "G" Distance "T"}
  }
  {
    description ⇐ "long identical strands"
    args ⇐ {strand1 ⇐ "GGACTGAAATCTG", strand2 ⇐ "GGACTGAAATCTG"}
    Test ⇐ {𝕊 ·: 0 ≡ args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    Test ⇐ {𝕊 ·: 9 ≡ args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "disallow first strand longer"
    error ⇐ "strands must be of equal length"
    Test ⇐ {𝕊 ·: "AATG" Distance "AAA"}
  }
  {
    description ⇐ "disallow second strand longer"
    error ⇐ "strands must be of equal length"
    Test ⇐ {𝕊 ·: "ATA" Distance "AGTG"}
  }
  {
    description ⇐ "disallow empty first strand"
    error ⇐ "strands must be of equal length"
    Test ⇐ {𝕊 ·: "" Distance "G"}
  }
  {
    description ⇐ "disallow empty second strand"
    error ⇐ "strands must be of equal length"
    Test ⇐ {𝕊 ·: "G" Distance ""}
  }
⟩
