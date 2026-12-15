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

# [[s e₂]] ← [[s e₁] [e₁+1 e₂]]
# compactranges ? ranges
Combine ← |1 (
  ⍆ # Make sure ranges are in order
  ⊸(
    ⊃(≡⊣     # All ends in max order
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

# [[s e] [s-n e-n]] ← [[s e]] m n
# possibleinputs ? ranges lt val
AddLT ← |3 (
  Combine⊂⊃(
    ≡(⊟⊃(↥⊙◌|⋅∘)°⊟) # GEQ can go through without change
    ▽⊸≡/≥           # Keep ranges where e >= s
    ⊙◌
  | ⊃(≡˜-⊙◌|⋅∘)      # Reverse add function on entire range
    ≡(⊟⊃(∘|↧⋅⊙-₁)°⊟) # LT can go through
    ▽⊸≡/≥            # Keep ranges where e >= s
  )
)

# [[s e] [s-n e-n]] ← [[s e]] m n
# possibleinputs ? ranges gt val
AddGT ← |3 (
  Combine⊂⊃(
    ≡(⊟⊃(∘|⋅↧)°⊟) # LEQ can go through without change
    ▽⊸≡/≥         # Keep ranges where e >= s
    ⊙◌
  | ⊃(≡˜-⊙◌|⋅∘)       # Reverse add function on entire range
    ≡(⊟⊃(↥⊙⋅+₁|⋅∘)°⊟) # GT can go through
    ▽⊸≡/≥             # Keep ranges where e >= s
  )
)

# [[n-e n-s]] ← [[s e]] n
# possibleinputs ? ranges val
Sub ← |2 (≡⇌-)

# [[s e] [n-e n-s]] ← [[s e]] m n
# possibleinputs ? ranges cond val
SubLT ← |3 (
  Combine⊂⊃(
    ≡(⊟⊃(↥⊙◌|⋅∘)°⊟) # GEQ can go through without change
    ▽⊸≡/≥           # Keep ranges where e >= s
    ⊙◌
  | ⊃(≡(⇌-)⊙◌|⋅∘)    # Reverse sub function on entire range
    ≡(⊟⊃(∘|↧⋅⊙-₁)°⊟) # LT can go through
    ▽⊸≡/≥            # Keep ranges where e >= s
  )
)

# [[s e] [n-e n-s]] ← [[s e]] m n
# possibleinputs ? ranges cond val
SubGT ← |3 (
  Combine⊂⊃(
    ≡(⊟⊃(∘|⋅↧)°⊟) # LEQ can go through without change
    ▽⊸≡/≥         # Keep ranges where e >= s
    ⊙◌
  | ⊃(≡(⇌-)⊙◌|⋅∘)     # Reverse sub function on entire range
    ≡(⊟⊃(↥⊙⋅+₁|⋅∘)°⊟) # GT can go through
    ▽⊸≡/≥             # Keep ranges where e >= s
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
  ⍥(Run⊙(⊸⊢↻₋₁)) ⊸⊃⧻[2026_2026]
  ⊙◌
)

⊜Parse ⊸≠@\n # Separate by newlines
Compute
/(+|+₁-°⊟)
