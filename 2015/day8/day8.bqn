l←•Flines "./input.txt"
H ← {𝕊⟨'\','x',c,d⟩:⊑(c⊸∊∧d⊸∊)"0123456789abcdef";𝕊𝕩:0} # Are the following 4 chars an hexadecimal code?
C ← {
  # Consume a string
  𝕊s:
    c←0 # counter
    p←0 # pointer
    Step ← {
      # One step
      𝕊p:'"'=p⊑s?p 1⊸+↩;
      𝕊p:H 4⊸↑p⊸↓s?c 1⊸+↩⋄p 4⊸+↩;
      𝕊p:'\'=p⊑s?c 1⊸+↩⋄p 2⊸+↩;
      𝕊p:
      c 1⊸+↩⋄p 1⊸+↩
    }
    (Step)•_while_(<⟜(≠s)) 0
    c
}
•Show +´(≠-C)¨l # part 1
