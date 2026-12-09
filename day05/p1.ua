# &fras "input.txt"
# ↘₋₁ # Trim newline
Lines ← {"[9] [*9] [/2] [1->9] [oct] [bksp]"}
°□⊢Lines
Parse ← ⍣(
  ⍩(14_0) °$"[bksp]" # [bksp] becomes (14,0)
| ⍩(13_0) °$"[oct]"  # [oct]  becomes (13,0)
| ⍩(⊂12⋕) °$"[/_]"   # [/n]   becomes (12,n)
| ⍩(⊂11⋕) °$"[*_]"   # [*n]   becomes (11,n)
| ⍩(⊂⊙⋕⋕) °$"[_->_]" # [n->m] becomes (n,m)
| ⍩(⊂10⋕) °$"[_]"    # [n]    becomes (10,n)
)
Run ← ⍣(
  ⍩(⌊÷₁₀) ⊙°[14 0]                  # Delete last char
| ⍩(⌝⊥10⊥8) ⊙°[13 0]                # Decimal to octal 
| ⍩(⌊˜÷) ⊙°[12 ∘]                   # Divides by n
| ⍩(×) ⊙°[11 ∘]                     # Multiplies by n
| ⍩(+×₁₀) ⊙°[10 ∘]                  # Appends n
| ⍩(⌝⊥10⨬(⊂|+⊙×⤙∊0)>₀⊸⧻⊥10) ⊙°[0 ∘] # Special case: convert 0 to n
| ⍩(⌝⊥10+⊙(×⊙-)⟜⊸˜∊⊥10) ⊙°⊟         # Converts ns into ms
)
Compute ← (
  ⍥(Run⊙(⊸⊢↻₁)) ⊙0 ⊸⧻
  ⊙◌?
)
⊜□ ⊸≠@  # Separate buttons by space character
≡Parse  # Categorize buttons

⟜≡¤        # 1-perms
⟜(⟜∘♭₃˙⊞⊟) # 2-perms
♭₃⊞⊂       # 3-perms

# n-perms      0 1 2  3
# each uniq #: 1 1 4 16
# running tot: 1 2 6 22
⊙⊙≡Compute # 1-perm results
⊙≡Compute  # 2-perm results
# ≡Compute   # 3-perm results
# ◴⊂⊂        # Only use unique results
# /+         # Sum
