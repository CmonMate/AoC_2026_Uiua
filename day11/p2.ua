# &fras "input.txt"
&fras "example.txt"
↘₋₁ # Trim newline
Parse ← |1 ⍣(
  ⍩([1 ⊃⋅⋕⋕]) °$"acc = acc + _ if acc < _"
| ⍩([2 ⊃⋅⋕⋕]) °$"acc = acc + _ if acc > _"
| ⍩([0 0 ⋕∘]) °$"acc = acc + _"
| ⍩([4 ⊃⋅⋕⋕]) °$"acc = _ - acc if acc < _"
| ⍩([5 ⊃⋅⋕⋕]) °$"acc = _ - acc if acc > _"
| ⍩([3 0 ⋕∘]) °$"acc = _ - acc"
)
# [[s-n e-n]] ← [[s e]] n
Add ← |2 (˜-)
# [[s-n e-n] [-inf m-1]] ← [[s e]] m n
AddLT ← |3 (
  &p "addlt"
  ?₃
  ⊃(▽⤚≤
  | ˜-▽⤚>⊙⊸+
  )
  ⊂
)
AddGT ← |3 (
  &p "addgt"
  ?₃
  ⊃(▽⤚≥
  | ˜-▽⤚<⊙⊸+
  )
  ⊂
)
Sub ← |2 (-)
SubLT ← |3 (
  &p "sublt"
  ?₃
  ⊃(▽⤚≤
  | -▽⤚<⊙⊸-
  )
  ⊂
)
SubGT ← |3 (
  &p "subgt"
  ?₃
  ⊃(▽⤚≥
  | -▽⤚>⊙⊸-
  )
  ⊂
)
Run ← |2 ⍣(
  ⍩(Add) ⊙°[0 0 ∘]  # acc - n
| ⍩(AddLT) ⊙°[1 ⊙∘] # (acc < m+n) ? acc - n : acc
| ⍩(AddGT) ⊙°[2 ⊙∘] # (acc > m+n) ? acc - n : acc
| ⍩(Sub) ⊙°[3 0 ∘]  # n - acc
| ⍩(SubLT) ⊙°[4 ⊙∘] # (acc > n-m) ? n - acc : acc
| ⍩(SubGT) ⊙°[5 ⊙∘] # (acc < n-m) ? n - acc : acc
)
Compute ← |1 (
  # Run each command in reverse, start with 2026
  ⍥(Run⊙(⊸⊢↻₋₁)) ⊸⊃⧻[2026]
  ⊙◌
)

⊜Parse ⊸≠@\n # Separate by newlines
Compute
⧻
