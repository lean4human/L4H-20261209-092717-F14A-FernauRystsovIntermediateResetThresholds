import Mathlib.Computability.DFA
import Mathlib.Data.Fintype.EquivFin

/-- Some word of length `n` maps the entire state set to a singleton, and
every word with singleton image has length at least `n`. -/
def FernauRystsov.HasResetThreshold {α Q : Type} (A : DFA α Q) (n : ℕ) : Prop :=
  ∃ w : List α, w.length = n ∧
    (∃ q : Q, (fun p => A.evalFrom p w) '' Set.univ = {q}) ∧
    ∀ v : List α, (∃ q : Q, (fun p => A.evalFrom p v) '' Set.univ = {q}) → n ≤ v.length

/-- Fernau and Rystsov, §7, second bullet. `DFA.inter` has the synchronous
direct product transition on the Cartesian product of the state sets. -/
def wishpool_target_prop : Prop :=
  ∀ r s m : ℕ, max r s ≤ m → m ≤ r + s →
    ∃ (α Q₁ Q₂ : Type) (A : DFA α Q₁) (B : DFA α Q₂),
      Finite α ∧ Nonempty α ∧ Finite Q₁ ∧ Nonempty Q₁ ∧ Finite Q₂ ∧ Nonempty Q₂ ∧
        FernauRystsov.HasResetThreshold A r ∧ FernauRystsov.HasResetThreshold B s ∧
        FernauRystsov.HasResetThreshold (A.inter B) m
