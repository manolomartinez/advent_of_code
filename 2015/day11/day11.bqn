i ← "cqjxjnds" 
f←-⟜49-⟜'0'"iol" #forbidden letters
Sum ⇐ {
  # Sum base 26
  s←⌽+´{(<⌈´≢¨𝕩)↑¨𝕩}⌾(⌽¨)𝕨‿𝕩
  ∾{'0'-˜•Fmt𝕩}⌾⊑ {∨`0≠𝕩}⊸/26⊸|⌾(1⊸↓) ⌽(s∾0) + 0∾0 {(𝕩+𝕨)⌊∘÷26}`s
}
Test ← {
  a ← f(¬∨´)∘∊˜𝕩
  b ← ∨´1‿1⊸≡˘2⊸↑˘(«⊸-)˘3↕𝕩
  c ← 2≤≠⍷=´¨⊸/<˘2↕𝕩
  ∧´a‿b‿c
}
Next ← {
  n←-⟜49-⟜'0'𝕩
  '0'+49+{𝕩Sum(⋈1)}•_while_{𝕊:¬Test𝕩}n
}

•Show n←Next i # part 1
•Show Next (Sum⟜(⋈1))⌾(-⟜49-⟜'0')n # part 2


