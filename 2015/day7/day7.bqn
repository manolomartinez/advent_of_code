a ← •Import "../../../Project Euler/aux.bqn"
lhs‿rhs←(¯2⊸↓¨⋈¯1⊸⊑¨)' '⊸a.Split¨•Flines "./input.txt"
lhs (∧´∊⟜"0123456789")◶⟨⊢,a.StrtoNat⟩¨¨↩
lhs (2≠≠)◶⟨0⊸∾,⊢⟩¨↩ # I nake NOT diadic to simplify my life
transform ← ⟨⟩•HashMap⟨⟩

RSHIFT ← {
  a.BinToNat»⍟𝕩16-⊸↑a.ToBin 𝕨
}
LSHIFT ← {
  a.BinToNat«⍟𝕩16-⊸↑a.ToBin 𝕨
}
NOT ← {
  a.BinToNat¬16-⊸↑a.ToBin 𝕩
}
AND ← {
  a.BinToNat(16-⊸↑a.ToBin 𝕨)∧(16-⊸↑a.ToBin 𝕩)
}
OR ← {
  a.BinToNat(16-⊸↑a.ToBin 𝕨)∨(16-⊸↑a.ToBin 𝕩)
}

ops ← "AND"‿"OR"‿"NOT"‿"LSHIFT"‿"RSHIFT"
funs ← AND‿OR‿NOT‿LSHIFT‿RSHIFT

U ← {
  lhs𝕊rhs:
    ns ← ((∧´•Type¨)¨lhs) # numbers
    (ns/rhs) transform.Set¨ ⊑¨ns/lhs
    #•Show (<"lx") ⊑∘∊ transform.Keys 0
    transform.Get⎊⊢ "lx"
    lhs (¬ns)⊸/↩
    rhs (¬ns)⊸/↩
    lhs (transform.Get⎊⊢)¨¨ ↩
    os ← {(3⊸=≠)∧(∧´(•Type∨{∨´𝕩⊸≡¨ops})¨)}¨lhs # operations
    (os/rhs)transform.Set¨{(⊑𝕩)((ops⊸(⊑∘⊐)<1⊸⊑𝕩)◶funs)2⊑𝕩}¨os/lhs
    lhs (¬os)⊸/↩
    rhs (¬os)⊸/↩
    lhs‿rhs
}

U´•_while_{𝕊:¬transform.Has "a"} lhs‿rhs
•Show r←transform.Get "a" # part 1

lhs‿rhs↩(¯2⊸↓¨⋈¯1⊸⊑¨)' '⊸a.Split¨•Flines "./input.txt"
idx←(/"b"⊸≡¨rhs)
lhs (∧´∊⟜"0123456789")◶⟨⊢,a.StrtoNat⟩¨¨↩
lhs (⋈r)⌾(idx⊸⊑) ↩
lhs (2≠≠)◶⟨0⊸∾,⊢⟩¨↩ # I nake NOT diadic to simplify my life
transform ↩ ⟨⟩•HashMap⟨⟩

U´•_while_{𝕊:¬transform.Has "a"} lhs‿rhs
•Show transform.Get "a" # part 2
