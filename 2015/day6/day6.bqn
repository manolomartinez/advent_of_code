a ← •Import "../../../Project Euler/aux.bqn"
i‿n←((1⊑¯4⊸⊑)¨⋈¯3⊸↑¨)' '⊸a.Split¨•Flines "./input.txt"
#cc ← (2/↕≠n)⊔((∧∘⍷⊸⊐⊑¨)⋈¨(∧∘⍷⊸⊐1⊸⊑¨))∾´ n {a.StrtoNat¨¨','⊸a.Split¨(⊑⋈2⊸⊑)𝕩}¨ ↩ # coordinate compression
n {a.StrtoNat¨¨','⊸a.Split¨(⊑⋈2⊸⊑)𝕩}¨↩
p←<˘⍉>i‿n # final parsed vector
Overlaps ← {
# Take two sets of coords:  𝕩 is the old one and w the new one,
# Return a vector with two members:
# 1. One set of coords which should change value
# 2. Various sets of coords which should not.
  ⟨⟨e,f⟩,⟨g,h⟩⟩𝕊⟨⟨a,b⟩,⟨c,d⟩⟩:
  change ← ⟨⟨e⌈a,b⌈f⟩,⟨g⌊c,h⌊d⟩⟩
  rest ← ⟨⟨⟨a,b⟩,⟨e⌊c,d⟩⟩,
  ⟨⟨a⌈g,b⟩,⟨c,d⟩⟩,
  ⟨⟨a⌈e,b⌈h⟩,⟨a⌈g,d⟩⟩,
  ⟨⟨a⌈e,b⟩,⟨g⌊c,f⌊d⟩⟩⟩
  change {i‿j𝕊k‿l:(i≤k)∧(j≤l)}´⊸/↩
  rest {i‿j𝕊k‿l:(i<k)∧(j<l)}´¨⊸/↩
  change‿rest
}
"nfo"⊸(⊑∘⊐) 'o'
init←⋈⟨0,⟨⟨0,0⟩,⟨999,999⟩⟩⟩

Consume ← {
  i‿n𝕊𝕩: # instruction, coords 
  i "nfo"⊸(⊑∘⊐)↩ # instruction number
  s ← i◶⟨1,0,¬⟩¨⊑¨𝕩 # new states
  o ← 1⊸⊑¨𝕩 # coords corresponding to each state
  c‿r←(⊑¨⋈1⊸⊑¨)n⊸Overlaps¨o
  c↩(0⊸≠∘≠1⊸⊑)¨⊸/s⋈¨c
  •Show ≠ result ← ⍷∧c∾∾´{𝕨⊸⋈¨𝕩}´¨(⊑¨𝕩)⋈¨r
  "result.txt" •file.Chars •Repr result
  result
}

#(⊑p)Consume init


