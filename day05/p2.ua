&fras "input.txt"
↘₋₁ # Trim newline
# "[9] [*9] [/2] [1->9] [oct] [bksp]"
Parse ← |1 ⍣(
  ⍩(14_0) °$"[bksp]" # [bksp] becomes (14,0)
| ⍩(13_0) °$"[oct]"  # [oct]  becomes (13,0)
| ⍩(⊂12⋕) °$"[/_]"   # [/n]   becomes (12,n)
| ⍩(⊂11⋕) °$"[*_]"   # [*n]   becomes (11,n)
| ⍩(⊂⊙⋕⋕) °$"[_->_]" # [n->m] becomes (n,m)
| ⍩(⊂10⋕) °$"[_]"    # [n]    becomes (10,n)
)
Run ← |2 memo(
  ⍣(⍩(⌊÷₁₀) ⊙°[14 0]                  # Delete last char
  | ⍩(⌝⊥10⊥8) ⊙°[13 0]                # Decimal to octal 
  | ⍩(⌊˜÷) ⊙°[12 ∘]                   # Divides by n
  | ⍩(×) ⊙°[11 ∘]                     # Multiplies by n
  | ⍩(+×₁₀) ⊙°[10 ∘]                  # Appends n
  | ⍩(⌝⊥10⨬(⊂|+⊙×⤙∊0)>₀⊸⧻⊥10) ⊙°[0 ∘] # Special case: convert 0 to n
  | ⍩(⌝⊥10+⊙(×⊙-)⟜⊸˜∊⊥10) ⊙°⊟         # Converts ns into ms
  )
)
Compute ← |1.2 (
  ⍥(Run⊙⊃⊢↻₁) ⊸⊃⧻0 # Run each command in list
)
Body ← |3.3 (
  ⊙≡Compute  # Get microwave result for each set of commands
  ⊙(×⊸≤₉₉₉₉) # Anything greater than 4 digits fails
  ⊃(◴⊂|¬∊)   # Grab unique results
  ⊙(⊏⊚)      #  and corresponding commands
  ⊙(♭₃⊸⊞⊂)   # Create next instructions
)

⊜□ ⊸≠@  # Separate buttons by space character
≡Parse  # Categorize buttons

⊸≡¤ # 1 length instructions
[0] # 0 buttons pressed gives 0
1   # Initial loop check
# Loop until there are no unique instructions left
⍢(⋅Body     # Runs the body whilst discarding loop bool
  ⊃⋅(/↧△)⊙∘ # Put # of instructions on top of stack
| ≠₀        # Makes sure there's at least one instruction left
)
⋅⊙⋅◌ # Pop everything off except list of possible results
/+
