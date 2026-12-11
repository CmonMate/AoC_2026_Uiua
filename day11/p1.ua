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
⊜□ ⊸≠@\n # Separate by newlines
≡(Parse°□)
