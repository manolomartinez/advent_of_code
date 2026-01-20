# This works for my input but, e.g., depends on c being sorted. So I don't know.
c←•Parsefloat¨•Flines "./input.txt"
wtshm ← ⟨⟩•HashMap⟨⟩
WTS ← {
# ways to put 𝕨 in the containers in 𝕩
  a𝕊b: wtshm.Has a‿b? wtshm.Get a‿b;
  a𝕊b: 
    r1←⋈⋈¨a⊸=¨⊸/b
    b a⊸>¨⊸/↩
    r2← {𝕊⟨c,d⟩:∾´(0<≠)⊸/∾¨¨⟜c(a-c)WTS d}¨((⊑⋈1⊸↓)¨¯2↓↓) a⊸≥⊸/b
    a‿b wtshm.Set (r1∾r2)
    r1∾r2
}
•Show ≠w←(∧´(>⟜0)¨)¨⊸/ ∾´150 WTS ∧c # part 1
•Show +´(⌊´=⊢)≠¨w # part 2
