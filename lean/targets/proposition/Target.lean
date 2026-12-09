import Mathlib

open scoped BigOperators ComplexOrder Matrix MatrixOrder
open Matrix

/-- The unnormalized Pauli matrices in the order I, X, Y, Z. -/
noncomputable def matenPauli : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ :=
  let X : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
  let Z : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]
  ![1, X, Complex.I • (X * Z), Z]

/-- The tensor product of the Pauli matrices selected by a process index. -/
noncomputable def matenPauliString {N : ℕ} (a : Fin N → Fin 4) :
    Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ k, matenPauli (a k) (x k) (y k)

/-- Complete positivity and trace preservation in the Pauli process representation. -/
def matenIsProcessCPTP {N : ℕ} (χ : Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ) : Prop :=
  χ.PosSemidef ∧
    ∑ a, ∑ b, χ a b • (matenPauliString b * matenPauliString a) = 1

/-- Partial trace over all process coordinates except k. -/
noncomputable def matenMarginal {N : ℕ}
    (χ : Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ) (k : Fin N) :
    Matrix (Fin 4) (Fin 4) ℂ :=
  fun i j => ∑ y, if y k = i then χ y (Function.update y k j) else 0

/-- The tensor product of the single-coordinate process marginals. -/
noncomputable def matenApproximation {N : ℕ} (χ : Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ) :
    Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ :=
  fun a b => ∏ k, matenMarginal χ k (a k) (b k)

/-- Squared Uhlmann fidelity, with the positive matrix square root. -/
noncomputable def matenSquaredFidelity {d : Type*} [Fintype d] [DecidableEq d]
    (ρ σ : Matrix d d ℂ) : ℝ :=
  (Matrix.trace (CFC.sqrt (CFC.sqrt ρ * σ * CFC.sqrt ρ))).re ^ 2

/-- The cyclic shift sends a basis word y to y composed with finRotate N. -/
noncomputable def matenWireShift (N : ℕ) :
    Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ :=
  (Matrix.of fun (x y : Fin N → Fin 2) => if y = x ∘ finRotate N then (1 : ℂ) else 0)ᵀ

/-- Coefficients of the cyclic shift in the unnormalized Pauli basis. -/
noncomputable def matenShiftCoeff (N : ℕ) (a : Fin N → Fin 4) : ℂ :=
  (2 ^ N : ℂ)⁻¹ * Matrix.trace (matenPauliString a * matenWireShift N)

/-- The rank-one process matrix of the cyclic-shift unitary. -/
noncomputable def matenShiftProcess (N : ℕ) : Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ :=
  Matrix.vecMulVec (matenShiftCoeff N) (star (matenShiftCoeff N))

/-- A universal lower bound and its explicit attainment by cyclic shifts. -/
def wishpool_target_prop : Prop :=
  (∀ N, 1 ≤ N → ∀ χ : Matrix (Fin N → Fin 4) (Fin N → Fin 4) ℂ,
    matenIsProcessCPTP χ →
      (1 / 4 ^ N : ℝ) ≤ matenSquaredFidelity χ (matenApproximation χ)) ∧
  (∀ N, 2 ≤ N →
    (∑ a, matenShiftCoeff N a • matenPauliString a = matenWireShift N) ∧
    matenIsProcessCPTP (matenShiftProcess N) ∧
    (∀ k, matenMarginal (matenShiftProcess N) k = (1 / 4 : ℂ) • 1) ∧
    matenSquaredFidelity (matenShiftProcess N) (matenApproximation (matenShiftProcess N)) =
      1 / 4 ^ N)
