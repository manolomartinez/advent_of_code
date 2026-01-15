a ← •Import "../../../Project Euler/aux.bqn"
v←8↑∨⍷∾´l←a.StrToNat⌾(2⊸⊑)¨0‿2‿4⊸⊏¨' '⊸a.Split¨•Flines "./input.txt"
l(1‿0‿2⊸⊏¨∾⊢)↩ # distances are symmetrical
DP←{⊑+´{/⟜(2⊸⊑¨l) 𝕩⊸≡¨2⊸↑¨l}¨<˘2↕𝕩⊏v}
perms ← (÷⟜2≠)⊸↑ 8 a.Permutations 8 # we only need the first half
•Show ⌊´DP¨perms # part 1
•Show ⌈´DP¨perms # part 2
