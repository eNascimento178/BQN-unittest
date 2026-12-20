⟨Modifier, Ability, Character⟩ ← •Import "dnd_character.bqn"

IsScore ← {(3≤𝕩)∧𝕩≤18}
Abilities ← {𝕊 c: ⟨c.strength, c.dexterity, c.constitution, c.intelligence, c.wisdom, c.charisma⟩}

⟨
  {
    description ⇐ "ability modifier for score 3 is -4"
    expected ⇐ ¯4
    Test ⇐ {𝕊 ·: Modifier 3}
  }
  {
    description ⇐ "ability modifier for score 4 is -3"
    expected ⇐ ¯3
    Test ⇐ {𝕊 ·: Modifier 4}
  }
  {
    description ⇐ "ability modifier for score 5 is -3"
    expected ⇐ ¯3
    Test ⇐ {𝕊 ·: Modifier 5}
  }
  {
    description ⇐ "ability modifier for score 6 is -2"
    expected ⇐ ¯2
    Test ⇐ {𝕊 ·: Modifier 6}
  }
  {
    description ⇐ "ability modifier for score 7 is -2"
    expected ⇐ ¯2
    Test ⇐ {𝕊 ·: Modifier 7}
  }
  {
    description ⇐ "ability modifier for score 8 is -1"
    expected ⇐ ¯1
    Test ⇐ {𝕊 ·: Modifier 8}
  }
  {
    description ⇐ "ability modifier for score 9 is -1"
    expected ⇐ ¯1
    Test ⇐ {𝕊 ·: Modifier 9}
  }
  {
    description ⇐ "ability modifier for score 10 is 0"
    expected ⇐ 0
    Test ⇐ {𝕊 ·: Modifier 10}
  }
  {
    description ⇐ "ability modifier for score 11 is 0"
    expected ⇐ 0
    Test ⇐ {𝕊 ·: Modifier 11}
  }
  {
    description ⇐ "ability modifier for score 12 is +1"
    expected ⇐ 1
    Test ⇐ {𝕊 ·: Modifier 12}
  }
  {
    description ⇐ "ability modifier for score 13 is +1"
    expected ⇐ 1
    Test ⇐ {𝕊 ·: Modifier 13}
  }
  {
    description ⇐ "ability modifier for score 14 is +2"
    expected ⇐ 2
    Test ⇐ {𝕊 ·: Modifier 14}
  }
  {
    description ⇐ "ability modifier for score 15 is +2"
    expected ⇐ 2
    Test ⇐ {𝕊 ·: Modifier 15}
  }
  {
    description ⇐ "ability modifier for score 16 is +3"
    expected ⇐ 3
    Test ⇐ {𝕊 ·: Modifier 16}
  }
  {
    description ⇐ "ability modifier for score 17 is +3"
    expected ⇐ 3
    Test ⇐ {𝕊 ·: Modifier 17}
  }
  {
    description ⇐ "ability modifier for score 18 is +4"
    expected ⇐ 4
    Test ⇐ {𝕊 ·: Modifier 18}
  }
  {
    description ⇐ "random ability is within range"
    Test ⇐ {𝕊 ·: IsScore Ability @}
  }
  {
    description ⇐ "random character is valid"
    Test ⇐ {𝕊 ·:
      character ← Character @
      ⟨
        IsScore character.strength
        IsScore character.dexterity
        IsScore character.constitution
        IsScore character.intelligence
        IsScore character.wisdom
        IsScore character.charisma
        character.hitpoints = 10+Modifier character.constitution
      ⟩
    }
  }
  {
    description ⇐ "each ability is only calculated once"
    Test ⇐ {𝕊 ·:
      character ← Character @
      (Abilities character) ≡ Abilities character
    }
  }
⟩
