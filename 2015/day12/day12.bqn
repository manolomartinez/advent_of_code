a ← •Import "../../../Project Euler/aux.bqn"
d←{{∾´(÷⟜2≠𝕩)/⋈⟨0,1⟩}⊸/¯1↓(≠𝕩)(«-⊢)/1»≠⟜«𝕩}m←∾´⥊¨∊⟜"-0123456789"¨c←•Fchars "./input.txt"
•Show +´a.StrToNat¨(d/↕(≠d))⊔m/c # part 1
