input ← "iwrupvqb"
Z ← {𝕊s: 5↑1⊑{stdin⇐s}•SH⋈"md5sum"}
•Show p1 ← (1⊸+)•_while_("00000"⊸≢∘Z input ∾ •Repr) 0 # part 1, takes a few minutes
Z2 ← {𝕊s: 6↑1⊑{stdin⇐s}•SH⋈"md5sum"}
•Show (1⊸+)•_while_("000000"⊸≢∘Z2 input ∾ •Repr) p1 # part 2, takes a few hours

