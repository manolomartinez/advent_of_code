a ← •Import "../../../Project Euler/aux.bqn"
•Show +´ ⟨⟨0,1⟩,⟨0,2⟩,⟨1,2⟩⟩⊸{(⌊´+(2⊸×+´))×´¨𝕨⊏¨(<𝕩)}¨ p←a.StrToNat¨¨ 'x'⊸a.Split¨ •Flines "./input.txt" # Part 1
•Show +´((2⊸×∘+´¯1⊸↓)+×´)¨∧¨ p # Part 2
