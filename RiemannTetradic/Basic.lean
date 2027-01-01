/-
Basic rational-coordinate model for points s = sigma + i*t.

This module does not define the Riemann zeta function or assert that a point
is one of its zeros.
-/

import Lean.Data.Rat

namespace RiemannTetradic

structure Point where
  sigma : Lean.Rat
  t : Lean.Rat

def inCriticalStrip (p : Point) : Prop :=
  0 < p.sigma ∧ p.sigma < 1

def onCriticalLine (p : Point) : Prop :=
  p.sigma = (1 / 2 : Lean.Rat)

def conjugate (p : Point) : Point :=
  ⟨p.sigma, -p.t⟩

def pointReflection (p : Point) : Point :=
  ⟨1 - p.sigma, -p.t⟩

def criticalReflection (p : Point) : Point :=
  ⟨1 - p.sigma, p.t⟩

end RiemannTetradic
