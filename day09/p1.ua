# Read file
# &fras "input.txt"
&fras "example.txt"

Parse ← |1 (
  ⊜∘⊸≠@\n
  # .  0
  # 7  3 0b0011
  # -  5 0b0101
  # F  6 0b0110
  # J  9 0b1001
  # | 10 0b1010
  # L 12 0b1100
  # # 15
  ⋉ ⬚@?⌝⊏0_3_5_6_9_10_12_15 ".7-FJ|L#"
)
# TODO work on whole array at once instead of window
FixTrace ← |1 (
  #?
  ⊂₄⊃(
    ⊡ 1_0 # West
    ∊ 0_5_6_12
  | ⊡ 2_1 # South
    ∊ 0_9_10_12
  | ⊡ 1_2 # East
    ∊ 0_3_5_9
  | ⊡ 0_1 # North
    ∊ 0_3_6_10
  | ⊡ 1_1 # Current value
  )
  #?
  ⟜(=₂/+) # Must be 2 1s to place a trace
  ⌝⊥ 2    # Sees what the trace would be
  ×
  ↥
  # ?₂
)
Iter ← |1 (
  ⬚15⌝↘1_1   # Pad top and left with walls (15)
  ⬚15⌝↘¯1_¯1 # Pad bottom and right with walls
  ?₁
  # TODO make work on whole array at once
  ◫FixTrace 3_3 # Get windows with new traces
)
PosTime ← |1 (
  +₁≡/+×¤1_1000⊚
)
PrintTime ← |1 (
  /+⊃[
    /+×13PosTime =₉  # @J
  | /+×11PosTime =₁₂ # @L
  | /+×7 PosTime =₃  # @7
  | /+×5 PosTime =₆  # @F
  | /+×3 PosTime =₅  # @-
  | /+×2 PosTime =₁₀ # @|
  ]
)

# $ F-7#F7
# $ L.....
# $ F..JF.
# $ L..7..
# $ F.....
# $ L-J#LJ
# &p PrintTime ?₁Parse

Parse
⍥Iter 2
⊸PrintTime

# ,≡≡(⊡1_1) # Put them back together
