import Lean

namespace Project198

theorem reversal_identity (a b c : Int) :
    (100*a + 10*b + c) -
    (100*c + 10*b + a) = 99*(a-c) := by
  omega

end Project198
