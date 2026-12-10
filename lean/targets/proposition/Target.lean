import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic

/-- The fibers of each derivative in a nonzero direction have size at most two. -/
def APNBreakingTarget.APN {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
    (F : M → M) : Prop :=
  ∀ a b : M, a ≠ 0 →
    (Finset.univ.filter fun x : M => F (x + a) + F x = b).card ≤ 2

/-- The translate of a binary linear subspace. -/
def APNBreakingTarget.affineFlat {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
    (a : M) (V : Submodule (ZMod 2) M) : Set M := {x | x - a ∈ V}

/-- An affine subspace over the two-element field, of arbitrary dimension. -/
def APNBreakingTarget.IsFlat {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
    (A : Set M) : Prop :=
  ∃ a V, A = APNBreakingTarget.affineFlat a V

/-- Conjecture 3.1 of arXiv:2609.22394v2. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] [DecidableEq K] [CharP K 2],
    let : Algebra (ZMod 2) K := ZMod.algebra K 2
    ∀ n : ℕ, Fintype.card K = 2 ^ n → ∀ F : K → K, APNBreakingTarget.APN F →
    ∀ k : ℕ, n / 2 + 1 ≤ k → k ≤ n - 1 →
    ∀ a : K, ∀ V : Submodule (ZMod 2) K, Module.finrank (ZMod 2) V = k →
      ¬ APNBreakingTarget.IsFlat (F '' APNBreakingTarget.affineFlat a V)
