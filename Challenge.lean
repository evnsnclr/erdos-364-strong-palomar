/-
Adapted from FormalConjectures/ErdosProblems/364.lean and
FormalConjecturesForMathlib/Data/Nat/Full.lean.
Copyright 2025 The Formal Conjectures Authors. Apache-2.0.
The imports and comments have been adapted for a standalone statement.
-/
module

public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.Data.Nat.Nth
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# A polynomial lower bound for the span of three powerful numbers

P. Erdős, Problems and results on number theoretic properties of consecutive
integers and related questions (1976), p. 31. This is the polynomial
variant of Problem 364. It does not exclude every triple of consecutive
powerful integers.
-/

@[expose] public section

namespace Nat

/-- Each prime dividing `n` must divide it to order at least `k`.
The finite prime factor set of zero is empty by convention. -/
def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p^k ∣ n

/-- A powerful number has no prime divisor of multiplicity one. -/
abbrev Powerful : ℕ → Prop := (2).Full

end Nat

open Nat

namespace Erdos364

/-- One positive real exponent works for all indices. This enumeration
prepends zero to the positive powerful numbers, so its index zero gives
one automatic inequality. The subtraction takes place in the reals. -/
theorem erdos_364.variants.strong :
    ∃ (c : ℝ) (h : c > 0), ∀ (k : ℕ),
    Nat.nth Powerful (k + 2) - Nat.nth Powerful k > (Nat.nth Powerful k : ℝ) ^ c := by
  sorry

end Erdos364
