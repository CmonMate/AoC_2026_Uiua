# Read file
# &fras "input.txt"
&fras "example.txt"

FixTrace ← ()
# Parsing
⊜∘⊸≠@\n

# Solve
⬚@#◫∘3_3      # Get windows of each spot with surrounding walls
≡(↘₋₁↘₁)↘₋₁↘₁ # Gets rid of the extra padding
≡≡FixTrace

# ≡≡(⊡1_1) # Put them back together
