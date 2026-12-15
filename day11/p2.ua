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
# [[s e₂]] ← [[s e₁] [e₁+1 e₂]]
# compactranges ? ranges
Combine ← |1 (
  ⍆ # Make sure ranges are in order
  ⊸(
    ⊃(≡⊣     # All ends
      ⬚¯∞↻₋₁ # Rotate right with -inf fill
    | ≡⊢     # All starts
    )
    ≠₁-  # Starts of each new range
    -₁\+ # Indexes for the new ranges
  )
  # Group the ranges by these indexes
  ⊕(⊟⊃(⊢⊢|⊣⊣)) # First and last number for the new ranges
)
# [[s-n e-n]] ← [[s e]] n
# possibleinputs ? ranges val
Add ← |2 (˜-)
# [[s n] [s-n e-n]] ← [[s e]] m n
# possibleinputs ? ranges cond val
AddLT ← |3 (
  Combine⊂⊃(
    ⊸≡(⊂ ⊙↧ °⊟)           # e = min(e, m)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊃(⋅+|≡⊣ ⟜˜- ⊙◌)       # m+n e [s-n e-n]
    ▽<                    # Keep ranges where e < m+n
  | ⊸≡(⊂⊃(↥⊙⋅∘|⋅∘)°⊟ ⊙+₁) # s = max(s, m+1)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊂⟜(                   # Keep original ranges as they fall through
      ⊃(⋅+|≡⊣ ⟜˜- ⊙◌)     # m+n e [s-n e-n]
      ▽<                  # Keep ranges where e < m+n
    )
  )
)
# [[s n] [s-n e-n]] ← [[s e]] m n
# possibleinputs ? ranges cond val
AddGT ← |3 (
  Combine⊂⊃(
    ⊸≡(⊂ ⊙↧ °⊟)       # e = min(e, m)
    ▽⊸≡/≥             # Keep ranges where e >= s
    ⊂⟜(               # Keep original ranges as they fall through
      ⊃(⋅+|≡⊢ ⟜˜- ⊙◌) # m+n s [s-n e-n]
      ▽>              # Keep ranges where s > m+n
    )
  | ⊸≡(⊂⊃(↥⊙⋅∘|⋅∘)°⊟ ⊙+₁) # s = max(s, m+1)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊃(⋅+|≡⊢ ⟜˜- ⊙◌)       # m+n s [s-n e-n]
    ▽>                    # Keep ranges where s > m+n
  )
)
# [[n-e n-s]] ← [[s e]] n
# possibleinputs ? ranges val
Sub ← |2 (≡⇌-)
# [[s n] [n-e n-s]] ← [[s e]] m n
# possibleinputs ? ranges cond val
SubLT ← |3 (
  Combine⊂⊃(
    ⊸≡(⊂ ⊙↧ °⊟)           # e = min(e, m)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊂⟜(                   # Keep original ranges as they fall through
      ⊃(⋅˜-|≡⊢ ⟜(≡⇌-) ⊙◌) # n-m s [n-e n-s]
      ▽>                  # Keep ranges where s > n-m
    )
  | ⊸≡(⊂⊃(↥⊙⋅∘|⋅∘)°⊟ ⊙+₁) # s = max(s, m+1)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊃(⋅˜-|≡⊢ ⟜(≡⇌-) ⊙◌)   # n-m s [n-e n-s]
    ▽>                    # Keep ranges where s > n-m
  )
)
SubGT ← |3 (
  Combine⊂⊃(
    ⊸≡(⊂ ⊙↧ °⊟)           # e = min(e, m)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊃(⋅˜-|≡⊣ ⟜(≡⇌-) ⊙◌)   # n-m s [n-e n-s]
    ▽<                    # Keep ranges where e < n-m
  | ⊸≡(⊂⊃(↥⊙⋅∘|⋅∘)°⊟ ⊙+₁) # s = max(s, m+1)
    ▽⊸≡/≥                 # Keep ranges where e >= s
    ⊂⟜(                   # Keep original ranges as they fall through
      ⊃(⋅˜-|≡⊣ ⟜(≡⇌-) ⊙◌) # n-m e [n-e n-s]
      ▽<                  # Keep ranges where e < n-m
    )
  )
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
  # ⍥(Run?₂⊙(⊸⊢↻₋₁)) ⊸⊃⧻[2026_2026]
  ⍥(Run⊙(⊸⊢↻₋₁)) ⊸⊃⧻[2384_2385]
  ⊙◌
)

# ⊜Parse ⊸≠@\n # Separate by newlines
◌
# [4_2385_4769] # 2384_2385
[1_2384_¯1] # 2384_2385
Compute
# /(+|+₁-°⊟)
