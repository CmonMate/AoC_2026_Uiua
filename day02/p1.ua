# Gets the distance to the next arg2 while on arg1
GetDist ← +₁◿₆-₁-
°□⊢Lines # Grab string
⋉"roygb" # Converts each letter to index in array (v unneeded)
# [0 1 2] # roy -> 6+1+1 = 8
# [4 2 1] # byo -> 4+4+5 = 13
# [5 4 2] # vby -> 5+5+4 = 14
⊂0       # Prepend 0
◫GetDist # Gets Distance between each pair of numbers
/+       # Sum the elements
