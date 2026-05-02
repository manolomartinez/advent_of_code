aux ← •Import "../../../Project Euler/aux.bqn"
hb‿db←•Parsefloat¨ ¯1⊸⊑¨' '⊸aux.Split¨•Flines "./input.txt"
hp‿mp←50‿500 # hit points and mana for player

# Let's try the graph way. 
# A full state is:
# * h: Player hit points
# * m: Player mana
# * a: Player armor
# * s: Shield effect
# * p: Poison effect
# * r: Recharge effect
# * b: Boss hit points
# First I'll code how each spell acts on a arbitrary state

init ← hp‿mp‿0‿0‿0‿0‿hb # initial state

E ← { # Effects
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← 𝕩
  ⟨hit,man+101×(rec>0),7×(shi>1),0⌈shi-1,0⌈poi-1,0⌈rec-1,0⌈bos-3×(poi>0)⟩
}
B ← { # Boss's turn
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E 𝕩
  ⟨0⌈hit-db-arm,man,arm,shi,poi,rec,bos⟩
}
M ← { # Magic Missile
  #•Show "Magic Missile!"
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E 𝕩
  B ⟨hit,0⌈man-53,arm,shi,poi,rec,0⌈bos-4⟩
}
D ← { # Drain
  #•Show "Drain!"
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E𝕩
  B ⟨hit+2,0⌈man-73,arm,shi,poi,rec,0⌈bos-2⟩
} 
S ← { # Shield
  #•Show "Shield!"
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E𝕩
  B ⟨hit,0⌈man-113,7,6,poi,rec,bos⟩
}
P ← { # Poison
  #•Show "Poison!"
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E𝕩
  B ⟨hit,0⌈man-173,arm,shi,6,rec,bos⟩
}
R ← { # Recharge
  #•Show "Recharge!"
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← E𝕩
  B ⟨hit,0⌈man-229,arm,shi,poi,5,bos⟩
}

# Now I need to calculate which spells are available for each possible state.
# A spell is available if and only if:
# * The counter for the spell is 1 or 0 (1 is fine because it will be
# zero when effects are calculated at the beginning of the turn)
# * The player has enough mana to buy the spell; or will have enough
# mana after a Recharge
#
# The graph is a collection of triples:
# 1. A state
# 2. The list of states it can get to
# 3. The cost of getting to those states
# There should be two special states too: WIN and LOSE

Cast ← {
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← 𝕩
  spells ← ⟨M,D,S,P,R⟩
  costs ← 53‿73‿113‿173‿229
  av_mana ← man + (rec > 0)×101
  payable ← av_mana ≥ costs
  inactive ← ⟨1, 1, shi≤1, poi≤1, rec≤1⟩
  children ← ((payable ∧ inactive) / spells)⊸{𝕨{𝕎𝕩}¨<𝕩}𝕩
  weights ←(payable ∧ inactive) / costs
  children‿weights
}
Lose ← {𝕩⋄⟨⟨"Lose"⟩,⟨0⟩⟩}
Win ← {𝕩⋄⟨⟨"Win"⟩,⟨0⟩⟩}

graph ← ⟨⟩•HashMap⟨⟩
Player ← { # This receives a state and calculates all possible subsequent states
# with the cost that it takes to get there, and puts them in the graph
  ⟨hit,man,arm,shi,poi,rec,bos⟩ ← 𝕩
  options ← ⟨bos=0,((hit=0)∨((man<53)∧(rec=0)))∧(bos>0),(hit>0)∧(bos>0)⟩
  actions ← ⟨Win,Lose,Cast⟩
  next ← (⊑options/actions){𝕎𝕩}𝕩
  𝕩 graph.Set next
  next
}
tv ← ⟨init⟩ # to visit
v ← ⟨"Win", "Lose"⟩ # visited
Step ← {
  tv‿v←𝕩
  ntv ← (¬∊⟜v)⊸/⍷∾´⊑¨Player¨tv
  ntv‿(v∾tv)
}
Step•_while_(0⊸≠≠∘⊑) tv‿v # This builds the graph, I think

# And now, for our next number, I need to calculate the cheapest path from the
# Win node to the init node, using something like Dijkstra's algorithm over
# the graph I just calculated

nodes ← (⋈"Win") ∾ tv ↩ graph.Keys 0 # to visit
distances ← 0∾(≠tv)/⋈∞
dijkstra ← nodes •HashMap distances
unvisited ← nodes

Parents ← {node←𝕩⋄{∨´¨node⊸≡¨¨⊑¨graph.Get¨𝕩}⊸/graph.Keys 0}
Dist ← {a‿b←(⊑¨⋈1⊸⊑¨)Player¨ Parents 𝕩⋄∾´(𝕩⊸≡¨¨a)/¨b}

Update ← { # Dijkstra updating
  c ← 𝕩⊑˜⊑⍋dijkstra.Get¨𝕩 # node with the minimum distance
  nodes ← Parents c
  distances ← (dijkstra.Get c) + Dist c
  old_distances ← dijkstra.Get¨ nodes
  nodes dijkstra.Set¨ distances ⌊´ old_distances
  uv ← (c⊸≢)¨⊸/ 𝕩
}

Update•_while_{init ≢ 𝕩⊑˜⊑⍋dijkstra.Get¨𝕩} unvisited
•Show dijkstra.Get init # part 1 --- takes like 10 minutes
