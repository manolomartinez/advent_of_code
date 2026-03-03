a ← •Import "../../../Project Euler/aux.bqn"
r‿s←(¯1⊸↓⋈¯1⊸⊑)•Flines "./input.txt"
r↩0‿2⊸⊏¨¯1⊸↓' '⊸a.Split¨r
F←{/𝕨⊸≡˘(≠𝕨)↕𝕩} # Find 𝕨 in 𝕩 
Sub←{ # Substitute a by b in c
  𝕊a‿b‿c:
   {∾´⟨(↕𝕩)⊸⊏c,b,((𝕩+≠a)+↕(≠c)-(𝕩+≠a))⊸⊏c⟩}¨ a F c
}
•Show ≠⍷∾´Sub¨r∾¨<(⋈s) # part 1

sd←1↓{+`(≥⟜17∧≤⟜42)¨𝕩-'0'}⊸⊔ s # sentence divided, 
•Show -⟜1(≠-(2⊸×+´∘("Y"⊸≡¨∨"Rn"⊸≡¨))) sd # part 2
