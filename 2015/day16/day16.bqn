a ← •Import "../../../Project Euler/aux.bqn"
n←1+↕≠s←(•Parsefloat⌾(1⊸⊑))¨¨':'⊸a.Split¨¨(¬' '⊸=)¨⊸/¨¨((∾´2↓' '⊸a.Split)⌾⊑)¨','⊸a.Split¨•Flines "./input.txt"
target ← (•Parsefloat⌾(1⊸⊑))¨((¯1⊸↓)⌾⊑)¨' '⊸a.Split¨ •Flines "./target.txt"
•Show ⊑/⟜n{∧´(1⊸⊑¨𝕩)=((⊑¨target)⊐(⊑¨𝕩))⊏(1⊸⊑¨target)}¨s # part 1
f←⟨=,>,=,<,=,=,<,>,=,=⟩
•Show ⊑/⟜n{∧´(i⊏f){𝕎´𝕩}¨(1⊸⊑¨𝕩)⋈¨(i←(⊑¨target)⊐(⊑¨𝕩))⊏(1⊸⊑¨target)}¨s # part 2
