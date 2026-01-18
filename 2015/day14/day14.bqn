a ← •Import "../../../Project Euler/aux.bqn"
l←•ParseFloat¨⌾(1⊸↓)¨0‿3‿6‿13⊸⊏¨' '⊸a.Split¨•Flines"./input.txt"
•Show ⌈´2503⊸{(1⊑𝕩)×(((⊑d)×⊑)+((⊑d)⌊1⊸⊑))𝕨((⌊÷)⋈|˜)+´d←2↓𝕩}¨l # part 1
•Show ⌈´+´˘⍉(⌈´=⊢)˘(1+↕2503){(1⊑𝕩)×(((⊑d)×⊑)+((⊑d)⌊1⊸⊑))𝕨((⌊÷)⋈|˜)+´d←2↓𝕩}⌜l # part 2

