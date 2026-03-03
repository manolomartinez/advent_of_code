a ← •Import "../../../Project Euler/aux.bqn"
r‿s←(¯1⊸↓⋈¯1⊸⊑)•Flines "./input.txt"
r↩0‿2⊸⊏¨¯1⊸↓' '⊸a.Split¨r
F←{/𝕨⊸≡˘(≠𝕨)↕𝕩} # Find 𝕨 in 𝕩 
Sub←{ # Substitute a by b in d
  𝕊a‿b‿c:
   {∾´⟨(↕𝕩)⊸⊏c,b,((𝕩+≠a)+↕(≠c)-(𝕩+≠a))⊸⊏c⟩}¨ a F c
}
•Show ≠⍷∾´Sub¨r∾¨<(⋈s) # part 1
# This is a context-free grammar, and I think I need to learn how to parse it. 
#
# The first thing is to divide the sentence and the rules into their component
# symbols. Each symbol appears to be either a capital letter or a capital letter
# followed by a small one.

ts←∧⍷sd←1↓{+`(≥⟜17∧≤⟜42)¨𝕩-'0'}⊸⊔ s # sentence divided, 
rd←(1⊸↓¨{+`(≥⟜17∧≤⟜42)¨𝕩-'0'}⊸⊔¨)⌾(1⊸⊑¨)r # rules divided
# Now we need to express the rules in Chomsky normal form.
#
# 1. ts have to be terminal symbols, because they appear in the sentence. They
# are not supposed to appear in the lhs, so whenever they do appear we need to
# create two rules: 
# A -> BC should turn into
# X -> A, and
# X -> BC for some new non-terminal symbol A
# Finally we substitute A everywhere by X
ts # These have to be terminal
nnt ← ('X'⊸∾¨'0'+49+↕≠ts) # new non-terminal symbols
ars←∧⍷∾´∾´⋈⌾⊑¨rd # all rule symbols
nrs←((+`×⊢)ars∊ts){(𝕨≠0)⊑⟨𝕩,(𝕨-1)⊑nnt⟩}¨ars # new rule symbols
rr←{(⊑⋈1⊸↓)∾´(<nrs)/˜¨<˘𝕩≡⌜ars}¨∾´¨⋈⌾⊑¨rd # old rules repackaged
nr←rr∾nnt⋈¨⋈¨ts
# I have separated terminal from non-terminal
# Now I need to create extra non-terminal symbols to turn those rules into
# Chomsky normal form
n←≠bi←⍷{2/↕(÷⟜2≠𝕩)}⊸⊔∾´(2<≠)¨⊸/1⊸⊑¨nr # I need these many extra rules
bi
nrb←('Y'⊸∾¨'0'+49+↕n)⋈¨bi # new rules from sets of two symbols
long ←((2<≠)¨1⊸⊑¨)⊸/nr # these are the long rules
lr←(⊑¨long)⋈¨∾´¨{(<⊑¨nrb)/˜¨<˘⍉(1⊑¨nrb)≡⌜1⊑{{2/↕÷⟜2≠𝕩}⊸⊔𝕩}⌾(1⊸⊑)𝕩}¨((2<≠)¨1⊸⊑¨)⊸/nr # long repackaged
# lr are the new rules, instead of long ones
short ←((2≥≠)¨1⊸⊑¨)⊸/nr
nnr ← short ∾ lr ∾ nrb 
# nnr are the final rules I will work with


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

 1 + 4 WTS 46

Rules ← {(𝕩⊸≡¨⊑¨𝕨)⊸/1⊸⊑¨𝕨} # rules involving a certain symbol in the lhs, in
# rule set 𝕨
⟨"Al"⟩⊸≡¨nnr Rules "Xa"
nnr Rules "Xa"
≠sd
1+2 WTS 290
1‿2‿3‿4 / ↕4
(/⟜(↕≠))1‿4‿5‿5
Rules "H"

P←{
  # Parse a string. The input should be the non-terminal symbol that we want to
  # generate the string from (𝕨), and the string (𝕩). The output should be a
  # sequence of non-terminal symbols the successive application of which
  # generates the string.
  # I don't know how to do this yet.
  nt𝕊s:∨´s⊸≡¨nnr Rules nt?⟨nt⟩;
  nt𝕊s:1=≠s?⟨⟩;
  nt𝕊s:
    n=≠s
    {1+(≠𝕩)WTS n-≠𝕩} nnr Rules nt
    #n WTS
}

'e' P sd

