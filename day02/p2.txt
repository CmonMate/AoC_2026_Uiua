# Gets the distance to the next arg2 while on arg1
GetDist ← +₁◿₆-₁-
°□⊢Lines # Grab string
⋉"rvbgy" # Converts each letter to index in array (o unneeded)
⍆        # Sorts so r come first, then v, b, g, y, o
≡˜- 6    # Converts back to normal range
⊂0       # Prepend 0
◫GetDist # Gets Distance between each pair of numbers
/+       # Sum the elements
