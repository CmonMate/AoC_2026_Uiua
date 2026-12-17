# Read file
&fras "input.txt"
# &fras "example.txt"

# Parsing
⊜∘ ⊸≠@\n # Split on newlines
=@#      # Trees are 1s, else 0s

# Solving
⊚          # Get coords of trees
⧅< 2       # Get all unique pairs
▽ ⊸≡(/=≡⊢) # Discard any pairs on different rows
≡(⊂⊃(
    # Compute all col dists
    ⊢    # Keep the corner it started at
  | /-≡⊣ # Distance between columns
  )
)
⧅< 2             # Get all unique pairs
▽ ⊸≡(/(×|=)⍉≡↘₁) # Discard any on different columns or different lengths
≡(⊂⊃(
    # Compute col distances now
    ⊢    # Top-left coord and col dist
  | /-≡⊢ # Distance between rows
  )
)
▽ ⊸≡(/=↙₋₂) # Compute all squares
# ≡↙₃ # Keep coord and side length
⧻
