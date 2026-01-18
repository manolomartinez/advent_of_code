a ← •Import "../../../Project Euler/aux.bqn"
n←≠v←(0=•Type¨)⊸/∨⍷∾´∾´¨l←({("lose"≡⊑𝕩)⊑1‿¯1×•Parsefloat 1⊑𝕩}⌾⊑)¨{(2‿3⊏𝕩)⋈(⊑𝕩)⋈¯1⊸↓¯1⊑𝕩}¨ ' '⊸a.Split¨•Flines "./input.txt"
# All relevant permutations (p) can start with the same guy
p←∾⟜(<⊑)¨(0⊸∾¨1+¨(n-1)a.Permutations n-1)⊏¨<v 
S←{+´+´(<˘(<˘2↕𝕩)(∧´∘∊)⌜(1⊸⊑¨l))/¨<⊑¨l} # score
•Show ⌈´S¨p # part 1
S2←{+´(¬⌊´=⊢)⊸×+´¨(<˘(<˘2↕𝕩)(∧´∘∊)⌜(1⊸⊑¨l))/¨<⊑¨l} # new score
•Show ⌈´S2¨p # part 2
