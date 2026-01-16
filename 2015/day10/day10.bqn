a ← •Import "../../../Project Euler/aux.bqn"
i←a.NumtoList 1113122113 #input
•Show ≠{∾´<˘⍉>((≠𝕩)(«-⊢)/1»≠⟜«𝕩)⋈((»≠⊢)⊸/𝕩)}⍟40 i # part 1, takes a few seconds
•Show ≠{∾´<˘⍉>((≠𝕩)(«-⊢)/1»≠⟜«𝕩)⋈((»≠⊢)⊸/𝕩)}⍟50 i # part 2, takes a few hours

# Apparently this can be done by leveraging Conway's "cosmological theorem".
