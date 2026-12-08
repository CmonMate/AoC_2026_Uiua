Lines ← {"[9] [*9] [/2] [1->9] [oct] [bksp]"}
Parse ← ⍣(
  ⍩(14_0) °$"[bksp]" # [bksp] becomes (14,0)
| ⍩(13_0) °$"[oct]"  # [oct]  becomes (13,0)
| ⍩(⊂12⋕) °$"[/_]"   # [/n]   becomes (12,n)
| ⍩(⊂11⋕) °$"[*_]"   # [*n]   becomes (11,n)
| ⍩(⊂⊙⋕⋕) °$"[_->_]" # [n->m] becomes (n,m)
| ⍩(⊂10⋕) °$"[_]"    # [n]    becomes (10,n)
)
Run ← ⍣(
  ⍩⊙(⌊÷₁₀) °[14 0]    # Delete last char
| ⍩⊙(⌝⊥₁₀⊥₈) °[13 0]  # Decimal to octal 
| ⍩⊙(⌊÷) °[12 ⋅]      # Divides by n
| ⍩⊙(×) °[11 ⋅]       # Multiplies by n
| ⍩⊙(+×10) °[10 ⋅]    # Appends n
| ⍩⊙(+×⊙-◡=⊥₁₀) °[⋅⋅] # Converts ns into ms
)
Compute ← (
  # ⍢(⟜⊸(⊡)-₁?|>₀) ⊸⧻
  0
  # ⍢(⊙(Run)-₁|>₀) ⊸⧻
  ⍥(˜Run⊙⊸⊢↻) ⊙⊸⧻
)

°□⊢Lines
⊜□ ⊸≠@  # Separate buttons by space character
≡Parse  # Categorize buttons

⟜≡¤        # 1-perms
⟜(⟜∘♭₃˙⊞⊟) # 2-perms
♭₃⊞⊂       # 3-perms

# ⊙⊙≡Compute # 1-perm results
⊙≡Compute # 2-perm results
# ≡Compute   # 3-perm results
# ◴⊂⊂ # Only use unique results
# /+  # Sum
