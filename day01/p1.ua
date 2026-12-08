# Input ← [57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76]
⍆Input # Sort the input
⊸⊛     # Produce another array with each input tied to a unique id
⊸⊕□    # Box like input nums together using their ids
≡(⧻°□) # Count # of elements in each box
≡(+⚂)  # Add some salt to the counts; Helps break ties so each of the top 3 numbers have different counts
⊙◴     # Deduplicate the sorted list
↙₋₃⊸⍆  # Grab the 3 greatest counts
˜⋉     # Get indices of those 3 greatest counts
⊏      # Grab the 3 nums with those greatest counts
/×     # Multiply every element in the resulting array
