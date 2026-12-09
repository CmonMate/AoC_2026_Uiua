# Experimental!
# &fras "input.txt"
# ↘₋₁ # Trim newline
Lines ← {"[9] [*9] [/2] [1->9] [oct] [bksp]"}
°□⊢Lines
Parse ← |1 ⍣(
  ⍩(14_0) °$"[bksp]" # [bksp] becomes (14,0)
| ⍩(13_0) °$"[oct]"  # [oct]  becomes (13,0)
| ⍩(⊂12⋕) °$"[/_]"   # [/n]   becomes (12,n)
| ⍩(⊂11⋕) °$"[*_]"   # [*n]   becomes (11,n)
| ⍩(⊂⊙⋕⋕) °$"[_->_]" # [n->m] becomes (n,m)
| ⍩(⊂10⋕) °$"[_]"    # [n]    becomes (10,n)
)
Run ← |2 ⍣(
  ⍩(⌊÷₁₀) ⊙°[14 0]                  # Delete last char
| ⍩(⌝⊥10⊥8) ⊙°[13 0]                # Decimal to octal 
| ⍩(⌊˜÷) ⊙°[12 ∘]                   # Divides by n
| ⍩(×) ⊙°[11 ∘]                     # Multiplies by n
| ⍩(+×₁₀) ⊙°[10 ∘]                  # Appends n
| ⍩(⌝⊥10⨬(⊂|+⊙×⤙∊0)>₀⊸⧻⊥10) ⊙°[0 ∘] # Special case: convert 0 to n
| ⍩(⌝⊥10+⊙(×⊙-)⟜⊸˜∊⊥10) ⊙°⊟         # Converts ns into ms
)
Compute ← |1.2 (
  ↻₋₁                 # Makes sure we start with 1st command
  ⍥(Run⊙(⊸⊢↻₁)) ⊙0 ⊸⧻ # rotates then takes runs top command
  ⊙↻₋₁                # Rotates back so array is in order
)
Loop ← |3.3 (
  ⊙≡Compute     # Compute the microwave result after each set of commands
  ⊙(×⊸≤₉₉₉₉)    # Anything greater than 4 digits fails
  ⊙(⊏⊚)⊃(◴⊂|¬∊) # Grab unique results and corresponding commands
  ⊙(♭₃⊸⊞⊂)      # Create next instructions
)
⊜□ ⊸≠@  # Separate buttons by space character
≡Parse  # Categorize buttons

[0]
⊙⊸≡¤ # 1 length instructions
# example takes at least 15 loops
⍢(:⊙⊸(/↧△)⋅Loop|≠₀) 1
# ◌
# ≡&p
# /+◌
# 35332647
# 13223357
#  3786257
