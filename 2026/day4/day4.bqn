l←•Flines "input.txt"
F←{
  ⌊´n/˜=´¨(≠¨(⍷⋈⊢))¨∾¨<˘(n←1+↕≠𝕩)⍷∘|⌜(('?'=𝕩)/(↕≠𝕩))⊸≢¨⊸/(⍷⊸⊐⊔↕∘≠)𝕩
}
•Show +´F¨l # 1st star
•Show F∾l # 2nd star
