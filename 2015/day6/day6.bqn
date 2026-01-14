a ← •Import "../../../Project Euler/aux.bqn"
i‿n←((1⊑¯4⊸⊑)¨⋈¯3⊸↑¨)' '⊸a.Split¨•Flines "./input.txt"
i "nfo"⊸(⊑∘⊐)¨↩
n {a.StrtoNat¨¨','⊸a.Split¨(⊑⋈2⊸⊑)𝕩}¨↩
p←<˘⍉>i‿n # final parsed vector
init ← 1000‿1000⥊1e6⥊0
Idx←{(<⊑𝕩)+↕1+-˜´𝕩}
Consume ← {
  i‿n𝕊𝕩: # instruction, coords 
  c←Idx n
  (i◶⟨1⊸∨,0⊸∧,¬⟩)⌾(c⊸⊑)𝕩
}
•Show +´∾´<˘init Consume´ ⌽p # part 1

Consume2 ← {
  i‿n𝕊𝕩: # instruction, coords 
  c←Idx n
  (i◶⟨1⊸+,0⊸≤⊸×-⟜1,2⊸+⟩)⌾(c⊸⊑)𝕩
}
•Show +´∾´<˘init Consume2´ ⌽p # part 2
