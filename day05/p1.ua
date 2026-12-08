Lines ← {"[9] [*9] [/2] [1->9] [oct] [bksp]"}
PopNotEq ← (
  ⊸(
    °□≠⊙(⬚0⊡0_0)
  )

  ⍥(◌)
)
Parse ← ⍣(
  ⍩(⊂10) $"[_]"
| ⍩(⊂11) $"[*_]"
| ⍩(⊂12) $"[/_]"
| ⍩(13_0) $"[oct]"
| ⍩(14_0) $"[bksp]"
| 0
)
# # [n]    becomes (10,n)
# ⤙( regex "\\[(\\d{1})\\]"
#   ⍥(¤⊂10⋕⊣⊢) ⊸(>₀⧻))
# # [*n]   becomes (11,n)
# ⤙( regex "\\[\\*(\\d{1})\\]"
#   ⍥(¤⊂11⋕⊣⊢) ⊸(>₀⧻))
# # [/n]   becomes (12,n)
# ⤙( regex "\\[/(\\d{1})\\]"
#   ⍥(¤⊂12⋕⊣⊢) ⊸(>₀⧻))
# # [oct]  becomes (13,0)
# ⤙( regex "\\[oct\\]"
#   ⍥(¤⊂13⋕⊣⊢) ⊸(>₀⧻))
# # [bksp] becomes (14,0)
# ⤙( regex "\\[bksp\\]"
#   ⍥(¤⊂14⋕⊣⊢) ⊸(>₀⧻))
# # [n->m] becomes (n,m)
# # ⤙regex "\\[(\\d{1})->(\\d{1})\\]"
# # ⍥(fix⊂11⋕⊣⊢) ⊸(>₀⧻) # TODO join the captured groups
# # PopNotEq 11 # TODO how to pop when not

°□⊢Lines
⊜□ ⊸≠@  # Separate buttons by space character
# Categorize buttons
Parse "[/9]"

# [10_9 11_9 12_2 1_9 13_0 14_0] # Correct translation
# ⊸(⧅>3)                         # Create all 1 to 3 perms of buttons
# ⊸△
# Compute result of each one
# Only use unique results
# Sum
