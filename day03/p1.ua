≡°□ Lines
⋉ ".#" # Trees are 1s, rest 0
# Row check
≡(˙⊞×)            # Check every pair of elem in each row if they are trees
¬⍥(⟜∘) ⊸⧻ ⊞≤⟜∘⇡⊸⧻ # Create array of upper triangles w/o diags
×                 # Apply mask
# Col check
BigUpper ← (
  ⊸(⟜×⊸˙×⧻)
  ⊙⟜∘
  ⊙⊙⊸(⌊÷)
  ⤙⊙(×)
  ×+₁
  ≥ +
)
˙⊞×      # Check every pair of row-pairs in each column if they are all trees
°△⊸△     # Create array of equiv 1D indices
BigUpper # Use these indices to mask out diagonals
×        # Apply Mask
⍥₄/+     # Sum up number of rects found