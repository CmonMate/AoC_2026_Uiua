≡°□ Lines
⋉ ".#" # Trees are 1s, rest 0
# Row check
⟜≡(˙⊞×)      # Check every pair of elem in each row if they are trees
⌵×≡(˙⊞- °△△) # create table of distances of each pair

¬⍥(⟜∘) ⊸⧻ ⊞≤⟜∘⇡⊸⧻ # Create array of upper triangles w/o diags
×                 # Apply mask
# Col check
# RowIndices ← (
  # ⟜(˙⊕¤⇡)
  # ⟜≡≡▽
  # ≡▽
# )
# ColIndices ← (
  # ⟜⇡
  # ⊙⊸[]
  # ⟜⍥(⊂)
  # ⟜▽⟜⇡
  # ⊙(¤⊕∘)
  # ⊙⊸[]
  # ⍥(⊂)
# )
# AddIndices ← (
  # ColIndices⊸⧻
  # ⊙(RowIndices⊸⧻)
  # ⍉⊟₃
# )
# NonZeroDists ← (
  # ♭₂        # Flatten to list of the col-row-length arrays
  # ▽⊸(≠0≡⊡2) # Get rid of ones with 0 dist
# )
# ColCheck ← (
  # ◡(⊙(⊡0)⊡0) # 0th elements on top of stack; Cols
  # ⊙⊙(
    # ◡(⊙(⊡1)⊡1)  # Then 1ths; Rows
    # ⊙⊙(⊙(⊡2)⊡2) # Then 2ths; Lengths
  # )
  # = # Must be in same column
  # ⊙(
    # -        # Difference of row indices 
    # ⊙⟜(≠₀⟜=) # Lengths must be equal and not zero
    # =        # Row distance and length mut be equal
  # )
  # ××× # All conditions must hold
# )
# AddIndices
# NonZeroDists
# ˙⊞ColCheck
# ⍥₂/+ # Sum up number of squares found
