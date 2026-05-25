p←∨•Parsefloat¨ •Flines "input.txt"
# I think I need to do dynamic programming: find in general the ways to
# calculate a number 𝕨 from a list of numbers 𝕩.
# For convenience, I'll assume that the list is sorted in decreasing order.
G←((¯1⊸↓)⋈(1⊸↓(↓¯1⊸↓↓)))
WTS ← {
  # Ways to sum 𝕨 with a subset of the numbers in »
  𝕊:𝕨>+´𝕩?⟨⟩; # no way to do it
  𝕊:𝕨<⌊´𝕩?⟨⟩; # no way to do it
  𝕊:𝕨=+´𝕩?⋈𝕩; # only one way to do it
  S:∨´𝕨⊸=¨𝕩?(⋈⋈𝕨)∾𝕨𝕊<⟜𝕨⊸/𝕩;
  # numbers that are higher than 𝕨 are useless
  a‿b←G𝕩
  ∾´{𝕨⊸∾¨𝕩}´¨{0⊸≠≠¨1⊸⊑¨𝕩}⊸/a⋈¨𝕊´¨<˘⍉>(𝕨-a)⋈b
}
•Show ⌊´×´¨((⌊´=⊢)≠¨)⊸/(÷⟜3+´p) WTS p #part 1
•Show ⌊´×´¨((⌊´=⊢)≠¨)⊸/(÷⟜4+´p) WTS p #part 2

# This works, but tbh I'm not entirely sure it should. I think I could find
# sets of weights for which it would not

