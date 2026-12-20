Tick ⇐ {
  size ← ≢𝕩
  padded ← (-2+size)↑(1+size)↑𝕩          # a border of dead cells
  counts ← {+´⥊𝕩}⎉2 3‿3↕padded           # each cell plus its neighbours
  (counts=3)∨𝕩∧counts=4
}
