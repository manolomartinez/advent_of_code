a ← •Import "../../../Project Euler/aux.bqn"
l←' '⊸a.Split•Fchars "input.txt"
Octal←{
  ·𝕊0:0;
  a.ListToNum ⌽⌊(1»d)÷˜𝕩|˜d←8⋆1+↕1+⌊÷´•math.Log10 𝕩‿8
}
fs ← ⟨10⊸×⊸+,×,⌊∘÷,{n←•Repr𝕨⋄⊑•Parsefloat n+(--´𝕩)×n=('0'+⊑𝕩)},Octal,{·𝕊𝕩:⌊∘÷⟜10𝕩}⟩
Parse←{
  # Returns the number of the function and the arguments if any
  f←⊑⎊0/"z*/-ob"∊𝕩
  a←(0⊸≤∧9⊸≥)⊸/-⟜'0'𝕩
  a↩(1=≠a)◶⟨⊢,⊑⟩ a
  f‿a
}
p ← Parse¨ l
Apply ← {
# Apply the function and arguments in 𝕩 to 𝕨
n𝕊f‿a:
n (0=≠a)◶⟨{𝕏}f⊑fs,{𝕏˜}f⊑fs⟩ a
}
c←∾´¨∾<˘n⋈⌜∾´<˘⋈⌜˜n←↕≠p # combination of 3 operations
•Show +´⍷¯1⊸⊑¨0⊸(Apply`¨) c⊏¨<p # 1st star

Recur ← {
  # Apply stuff while the set of numbers chances
  10000⊸>⊸/⍷∾<˘𝕩 Apply⌜ p
}

# Fixed point from the crate
•Show +´Recur{𝕊∘⊢⍟≢⟜𝔽𝕩} ⋈0 # 2nd star
