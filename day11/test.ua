# Combine ← |1 (
#   ⊸˙⊞(=+₁⊣⊙⊢)
#   ˙⊞˜⊂⇡⊸⧻
#   ⍆˜▽∩♭₋₁
#   # ♭⬚∞≡⊚
#   # ◡⬚∞⊏
#   # ⊙˜⊙∘
#   # ≡(⊂↧⊙(⊙↘₁⊸⊢)⊢)
#   # ⊙(≠∞)
#   # ˜▽
#   ?
# )

Combine ← |1 (
  ⍆ # Make sure ranges are in order
  ⊸(
    ⊃(\↥≡⊣   # All ends in max order
      ⬚¯∞↻₋₁ # Rotate right with -inf fill
    | ≡⊢     # All starts
    )
    >₁-  # Starts of each new range; Allows overlap
    -₁\+ # Indexes for the new ranges
  )
  # Group the ranges by these indexes
  ⊕(⊟⊃(⊢⊢|/↥≡⊣)) # First and last number for the new ranges
)

# [2026_2026 2020_2025 2018_2018]
[4_6 3_7 25_25 19_23 20_24] # [3_7 19_25]
Combine
