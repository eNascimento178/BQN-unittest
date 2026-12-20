Spiral_matrix ⇐ {
  𝕊 0: 0‿0⥊0 ;
  𝕊 n:
  runs ← n∾2/⌽1+↕n-1                    # cells walked before each turn
  steps ← runs/(≠runs)⥊⟨1,n,¯1,-n⟩      # right, down, left, up as index steps
  n‿n⥊1+⍋+`steps
}
