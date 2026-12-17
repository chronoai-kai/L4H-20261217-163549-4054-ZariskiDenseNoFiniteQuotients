import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Algebra.MvPolynomial.Eval

abbrev RationalSLTwo := Matrix.SpecialLinearGroup (Fin 2) ℚ

def matrixValue (P : MvPolynomial (Fin 2 × Fin 2) ℚ) (g : RationalSLTwo) : ℚ :=
  MvPolynomial.eval (fun ij => g ij.1 ij.2) P

def denseInSLTwo (H : Subgroup RationalSLTwo) : Prop :=
  ∀ P : MvPolynomial (Fin 2 × Fin 2) ℚ,
    (∀ g ∈ H, matrixValue P g = 0) → ∀ g : RationalSLTwo, matrixValue P g = 0

def noFiniteImage (H : Subgroup RationalSLTwo) : Prop :=
  ∀ (F : Type) [Group F] [Finite F] (φ : H →* F), ∀ h : H, φ h = 1

def wishpool_target_prop : Prop :=
  ∀ H : Subgroup RationalSLTwo, denseInSLTwo H → noFiniteImage H → H = ⊤