import Mathlib

/-- The value and number of twos in an expression built using addition and multiplication. -/
inductive ZhangTwoComplexityRepresentation : ℕ → ℕ → Prop where
  | two : ZhangTwoComplexityRepresentation 2 1
  | add {a b i j : ℕ} :
      ZhangTwoComplexityRepresentation a i →
      ZhangTwoComplexityRepresentation b j →
      ZhangTwoComplexityRepresentation (a + b) (i + j)
  | mul {a b i j : ℕ} :
      ZhangTwoComplexityRepresentation a i →
      ZhangTwoComplexityRepresentation b j →
      ZhangTwoComplexityRepresentation (a * b) (i + j)

def wishpool_target_prop : Prop :=
  ∀ (m u r : ℕ), 2 ≤ u → 1 ≤ r →
    IsLeast { count : ℕ | ZhangTwoComplexityRepresentation (2 ^ m * (2 ^ u + 2) ^ r) count }
      (m + (u + 1) * r)
