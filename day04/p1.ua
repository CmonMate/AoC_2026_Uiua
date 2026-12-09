# Experimental!
Lines
⍚(⋉ "?roygbv") # Convert to #s s.t. ?=0
# ⬚0≡°□          # Add 0s at end as they do not change results
Loop ← (
  ⟜∘ -₁
  ⊙⤙(
    ⊡
    ⧻°□ # just grabs length of each string atm TODO do something else
  )
)
⍢(Loop|≠₀) ⊸⧻
# ⍚(≡⊜∘ ▽ ⊙⇡ ⊸⇡⧻) # Create every n sized element partition of each row
# Check which partitions work
# Greedy group while not caring about 0s
