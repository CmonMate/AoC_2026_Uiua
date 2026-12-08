# Optimizations
# no need to check further button presses after one that results in 0 or any other number previously seen
Run ← ⍣(
  ⍩(⌊÷₁₀) ⊙°[14 0]          # Delete last char
| ⍩(⌝⊥10⊥8) ⊙°[13 0]        # Decimal to octal 
| ⍩(⌊˜÷) ⊙°[12 ∘]           # Divides by n
| ⍩(×) ⊙°[11 ∘]             # Multiplies by n
| ⍩(+×₁₀) ⊙°[10 ∘]          # Appends n
| ⍩(+) ⊙°[0 ∘]              # Special case: convert 0 to n
| ⍩(⌝⊥10+⊙(×⊙-)⟜⊸˜∊⊥10) ⊙°⊟ # Converts ns into ms
)

# [3]: 0 -> 3 -> 33
⤚Run⤚⊸Run 0 10_3
# [*11]: 0 -> 0; 123 -> 1353
⤚Run 0 11_11
⤚Run 123 11_11
# [/7]: 118 -> 16 -> 2
⤚Run⤚⊸Run 118 12_7
# [1->8]: 101 -> 808
⤚Run 101 1_8
# [0->8]: 0 -> 8
⤚Run 0 0_8
# [oct]: 123 -> 173 -> 255
⤚Run⤚⊸Run 123 13_0
# [bksp]: 26 -> 2 -> 0 -> 0
⤚Run⤚⊸Run⤚⊸Run 26 14_0
