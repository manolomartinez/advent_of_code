a ← •Import "/home/manolo/Software/bqn-libs/primes.bqn"
t←÷⟜10 input ← 29000000 # target
C ← {
  b‿e←<˘a.FactorExponents𝕩
  ×´¨b⊸⋆¨{∾´<˘𝕨∾⌜𝕩}´↕¨1+e
}
•Show n←(1⊸+)•_while_(t>+´∘C) 2 # part 1

t2←÷⟜11 input
C2←(50≥(¯1⊸⊑÷¨⊢))⊸/C
•Show (1⊸+)•_while_(t2>+´∘C2) n # part 2



