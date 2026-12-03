p←∾/¨⟜{<˘⋈⌜˜↕≠𝕩}l←'#'⊸=¨•Flines "input.txt"
Square ← {
  a‿b𝕊c‿d:
  ∧´⟨c‿b,a‿d⟩∊p
}
•Show +´{≠l/˜𝕩⊸Square¨l←𝕩⊸(=´∘-)¨⊸/𝕩⊸(∧´∘<)¨⊸/p}¨p # 1st star
Square2 ← {
  D←(+´∘⋆⟜2∘-)
  sidesq←÷⟜2 𝕨D𝕩
  r←⟨𝕨,𝕩⟩∾(sidesq=𝕨⊸D)¨⊸/(sidesq=𝕩⊸D)¨⊸/p
  (4=≠)◶⟨⟨⟩,r⟩r
}
•Show -⟜1≠⍷∧¨∾´{𝕩⊸Square2¨𝕩⊸{a‿b𝕊c‿d:d>b}¨⊸/p}¨p # 2nd star


