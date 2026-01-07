m ← ⟨¯1‿0,0‿1,0‿¯1,1‿0⟩ # moving in the grid
•Show ≠⍷⟨⟨0,0⟩⟩∾ (<0‿0) +⟜{(⊑"v><^"⊐𝕩)⊑m}` d←¯1↓•file.Chars "./input.txt" # part 1
•Show ≠⍷⟨⟨0,0⟩⟩∾∾´{(<0‿0) +⟜{(⊑"v><^"⊐𝕩)⊑m}`𝕩}¨ ((¬⋈⊢)(⌊=⊢)÷⟜2↕≠d)/¨<d # part 2
