aux ← •Import "../../../Project Euler/aux.bqn"
r‿c←•Parsefloat¨¯1⊸↓¨(¯3⊸⊑⋈¯1⊸⊑)' '⊸aux.Split ⊑•Flines "./input.txt"
Number←{
# Find number from place in the matrix
r‿c←𝕩
n←r+c-2
c+÷⟜2 n×n+1 # number at the top of the column
}

•Show (33554393|252533⊸×)⍟(-⟜1 Number r‿c) 20151125 # part 1

# And that's it!
