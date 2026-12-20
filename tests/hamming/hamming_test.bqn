⟨Distance⟩ ← •Import "hamming.bqn"

⟨
  {
    description ⇐ "empty strands"
    expected ⇐ 0
    Test ⇐ {𝕊 ·: "" Distance ""}
  }
  {
    description ⇐ "single letter identical strands"
    expected ⇐ 0
    Test ⇐ {𝕊 ·: "A" Distance "A"}
  }
  {
    description ⇐ "single letter different strands"
    expected ⇐ 1
    Test ⇐ {𝕊 ·: "G" Distance "T"}
  }
  {
    description ⇐ "long identical strands"
    args ⇐ {strand1 ⇐ "GGACTGAAATCTG", strand2 ⇐ "GGACTGAAATCTG"}
    expected ⇐ 0
    Test ⇐ {𝕊 ·: args.strand1 Distance args.strand2}
  }
  {
    description ⇐ "long different strands"
    args ⇐ {strand1 ⇐ "GGACGGATTCTG", strand2 ⇐ "AGGACGGATTCT"}
    expected ⇐ 9
    Test ⇐ {𝕊 ·: args.strand1 Distance args.strand2}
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
