a ← •Import "../../../Project Euler/aux.bqn"
i←•ParseFloat¨¨((¯1⊸↓¨)⌾(¯1⊸↓))¨(2×1+↕5)⊸⊏¨' '⊸a.Split¨•Flines "./input.txt"
i1←>¯1⊸↓¨i
wtshm ← ⟨⟨1,1⟩⟩ •HashMap ⟨⋈1⟩
WTS ← {
# ways to sum 𝕩 in 𝕨 numbers
  0𝕊𝕩: ⟨⟩;
  1𝕊𝕩: ⟨𝕩⟩;
  t𝕊s: wtshm.Has t‿s? wtshm.Get t‿s;
  t𝕊s: 
    r←∾´{𝕩⊸∾¨(t-1)WTS(s-𝕩)}¨↕s+1
    t‿s wtshm.Set r
    r
}
•Show ⌈´s←{×´(0⌈+´)˘⍉𝕩×i1}¨r←4 WTS 100 # part 1
•Show ⌈´(500⊸=¨+´¨r×<¯1⊸⊑¨i)/s # part 2
