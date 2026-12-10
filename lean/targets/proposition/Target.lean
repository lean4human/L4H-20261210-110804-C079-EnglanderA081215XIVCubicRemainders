import Mathlib

/-- The numerator in the definition of OEIS A081215. -/
def englanderA081215Numerator (n : ℕ) : ℤ :=
  (n : ℤ) ^ (n + 1) + (-1 : ℤ) ^ n

/-- The integer quotient defining OEIS A081215. -/
def englanderA081215 (n : ℕ) : ℤ :=
  englanderA081215Numerator n / ((n : ℤ) + 1) ^ 2

/-- Twice the prescribed least remainder for each residue class modulo six. -/
def englanderA081215TwiceRemainder (n : ℕ) : ℤ :=
  let z : ℤ := n
  match n % 6 with
  | 0 => z ^ 3 + z ^ 2 - z
  | 1 => z ^ 3 - 2 * z ^ 2 + 2 * z - 1
  | 2 => z ^ 3 + 3 * z ^ 2 - z - 2
  | 3 => z ^ 3 - 2 * z ^ 2 + 1
  | 4 => z ^ 3 + z ^ 2 + z - 2
  | _ => z ^ 3 - 1

/-- Conjecture XIV, using twice the least remainder and recording quotient exactness. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n →
    ((n : ℤ) + 1) ^ 2 * englanderA081215 n = englanderA081215Numerator n ∧
    2 * (englanderA081215 n % ((n : ℤ) ^ 3 - 1)) = englanderA081215TwiceRemainder n
