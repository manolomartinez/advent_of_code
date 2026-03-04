aux ← •Import "../../../Project Euler/aux.bqn"
h‿d‿a←•Parsefloat¨ ¯1⊸⊑¨' '⊸aux.Split¨•Flines "./input.txt"
shop ← "Weapons:    Cost  Damage  Armor
Dagger        8     4       0
Shortsword   10     5       0
Warhammer    25     6       0
Longsword    40     7       0
Greataxe     74     8       0

Armor:      Cost  Damage  Armor
Leather      13     0       1
Chainmail    31     0       2
Splintmail   53     0       3
Bandedmail   75     0       4
Platemail   102     0       5

Rings:      Cost  Damage  Armor
Damage +1    25     1       0
Damage +2    50     2       0
Damage +3   100     3       0
Defense +1   20     0       1
Defense +2   40     0       2
Defense +3   80     0       3"

w‿ar‿r←•Parsefloat¨¨¨ ¯3⊸↑¨¨((0⊸<≠¨)⊸/)¨¨' '⊸aux.Split¨¨ 1‿3‿5⊏(/⟨1,5,2,5,2,6⟩) ⊔ (@+10)⊸aux.Split shop
ar ⟨⟨0,0,0⟩⟩⊸∾↩ # dummy armor
r ↩ r ∾ +´¨(2 aux.Permutations 6) ⊏¨ <r # add combinations of two rings
r ⟨⟨0,0,0⟩⟩⊸∾↩ # dummy ring
c ← {∾´<˘𝕨+⌜𝕩}´ w‿ar‿r # All valid combinations
((h×d) + 100×a)
V ← {·‿x‿y←𝕩⋄(⌈h÷x-a)≤(⌈100÷d-y)} # winning combination
•Show ⌊´⊑¨V¨⊸/c # part 1
V2 ← {·‿x‿y←𝕩⋄db←⌈´⟨1,d-y⟩⋄dp←⌈´⟨1,x-a⟩⋄(⌈h÷dp)>⌈100÷db} # losing combination
•Show ⌈´⊑¨V2¨⊸/c # part 2
