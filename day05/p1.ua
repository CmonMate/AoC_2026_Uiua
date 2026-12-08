Lines ← {"[9] [*9] [/2] [1->9] [oct] [bksp]"}

°□⊢Lines
⊜□ ⊸≠@  # Separate buttons by space character
# Categorize buttons
"[/9]"
# [n]    becomes (10,n)
⊸regex "\\[(\\d{1})\\]"
⍥(⊂10⋕⊣⊢) ⊸(>₀⧻)
⍥(◌) ⊸(°□≠₁₀⬚0⊡0_0)

# [*n]   becomes (11,n)
# [/n]   becomes (12,n)
# [n->m] becomes (n,m)
# [oct]  becomes (13,0)
# [bksp] becomes (14,0)

# [10_9 11_9 12_2 1_9 13_0 14_0] # Correct translation
# ⊸(⧅>3)                         # Create all 1 to 3 perms of buttons
# ⊸△
# Compute result of each one
# Only use unique results
# Sum
