aux ← •Import "../../../Project Euler/aux.bqn"
out←≠ins←(','⊸≠⊸/)⌾(1⊸⊑)¨' '⊸aux.Split¨•Flines "input.txt"
rs←0‿0 # registers
Hlf←{⟨r⟩←𝕩⋄rs(÷⟜2)⌾((⊑/r⊸≡¨"a"‿"b")⊸⊑)↩⋄1}
Tpl←{⟨r⟩←𝕩⋄rs(×⟜3)⌾((⊑/r⊸≡¨"a"‿"b")⊸⊑)↩⋄1}
Inc←{⟨r⟩←𝕩⋄rs↩(r⊸≡¨"a"‿"b")+rs⋄1}
Jmp←{⟨r⟩←𝕩⋄•Parsefloat'+'⊸≠⊸/r}
Jie←{
  r‿j←𝕩
 ((⌊=⊢)÷⟜2⊑(r⊸≡¨"a"‿"b")⊸/rs)⊑⟨1,•Parsefloat'+'⊸≠⊸/j⟩
}
Jio←{
  r‿j←𝕩
 (1=⊑(r⊸≡¨"a"‿"b")⊸/rs)⊑⟨1,•Parsefloat'+'⊸≠⊸/j⟩
}
names ← "hlf"‿"tpl"‿"inc"‿"jmp"‿"jie"‿"jio"
funcs ← Hlf‿Tpl‿Inc‿Jmp‿Jie‿Jio
Next ← {
# Receives an instruction number, runs it and returns another instruction number
  i ← 𝕩⊑ins
  𝕩+((⊑/(⊑i)⊸≡¨names)⊑funcs){𝕎1↓𝕩}i 
}
Next•_while_(<⟜out) 0
•Show 1⊑rs # part 1
rs ↩ 1‿0
Next•_while_(<⟜out) 0
•Show 1⊑rs # part 2
