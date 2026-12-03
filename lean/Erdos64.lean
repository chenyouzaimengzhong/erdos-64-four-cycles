import Init.Grind.Module.Basic

namespace Erdos64

open Lean.Grind
open Lean.Grind.AddCommMonoid

/-- A simple four-cycle starting at x, with all six inequalities explicit. -/
def FourCycleAt {V : Type} (E : V → V → Prop) (x : V) : Prop :=
  ∃ a b c : V, x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    E x a ∧ E a b ∧ E b c ∧ E c x

/-- In a translation-invariant simple undirected graph on an abelian group,
three distinct neighbours of zero force a four-cycle through every vertex. -/
theorem abelian_case {V : Type} [AddCommGroup V] (E : V → V → Prop)
    (loopless : ∀ x, ¬ E x x)
    (symm : ∀ {x y}, E x y → E y x)
    (shift : ∀ t {x y}, E x y → E (t + x) (t + y))
    (degree : ∃ a b c, E 0 a ∧ E 0 b ∧ E 0 c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (x : V) : FourCycleAt E x := by
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := degree
  have pick : ∃ d, E 0 d ∧ a ≠ d ∧ a + d ≠ 0 := by
    by_cases h : a + b = 0
    · refine ⟨c, hc, hac, fun k => hbc ?_⟩
      exact (AddCommGroup.add_right_inj a b c).mp (h.trans k.symm)
    · exact ⟨b, hb, hab, h⟩
  obtain ⟨d, hd, had, hsum⟩ := pick
  have step (t : V) {s : V} (hs : E 0 s) : E t (t + s) := by
    simpa only [add_zero] using shift t hs
  have e₁ := step x ha
  have e₂ := step (x + a) hd
  have e₃ : E (x + (a + d)) (x + d) := by
    have h := symm (step (x + d) ha)
    simpa only [add_assoc, add_comm d a] using h
  have e₄ := symm (step x hd)
  have distinct {u v : V} (h : E u v) : u ≠ v := by
    intro eq
    subst v
    exact loopless u h
  have edge₂ : E (x + a) (x + (a + d)) := by
    simpa only [add_assoc] using e₂
  refine ⟨x + a, x + (a + d), x + d, distinct e₁, ?_, (distinct e₄).symm,
    distinct edge₂, ?_, distinct e₃, e₁, edge₂, e₃, e₄⟩
  · intro h
    apply hsum
    apply (AddCommGroup.add_right_inj x (a + d) 0).mp
    simpa only [add_zero] using h.symm
  · exact fun h => had ((AddCommGroup.add_right_inj x a d).mp h)

#print axioms abelian_case

end Erdos64
