&fras "input.txt"
# &fras "example.txt"
↘₋₁ # Trim newline
Parse ← |1 ⍣(
  ⍩([1 ⊃⋅⋕⋕]) °$"acc = acc + _ if acc < _"
| ⍩([2 ⊃⋅⋕⋕]) °$"acc = acc + _ if acc > _"
| ⍩([0 0 ⋕∘]) °$"acc = acc + _"
| ⍩([4 ⊃⋅⋕⋕]) °$"acc = _ - acc if acc < _"
| ⍩([5 ⊃⋅⋕⋕]) °$"acc = _ - acc if acc > _"
| ⍩([3 0 ⋕∘]) °$"acc = _ - acc"
)
Run ← |2 ⍣(
  ⍩(+) ⊙°[0 0 ∘]
| ⍩(+⊙×⟜≥) ⊙°[1 ⊙∘]
| ⍩(+⊙×⟜≤) ⊙°[2 ⊙∘]
| ⍩(-) ⊙°[3 0 ∘]
| ⍩(⨬⊙◌-⤚≥) ⊙°[4 ⊙∘]
| ⍩(⨬⊙◌-⤚≤) ⊙°[5 ⊙∘]
)
Compute ← |1.2 (
  # Run each command in a list, start with 2026
  ⍥(Run⊙⊃⊢↻₁) ⊸⊃⧻2026
)

⊜□ ⊸≠@\n # Separate by newlines
≡(Parse°□)
Compute
⊙◌
