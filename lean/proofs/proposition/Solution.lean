-- trureturing-ref: 5a49083d709c2ff61720163c111efd10d8ac4d58
import Target
import D5.S3.Arith.Additive.WesleyFibonacciFourTermAvoidance

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro _N _hN
  obtain ⟨c, hglobal, _⟩ :=
    D5.S3.Arith.Additive.WesleyFibonacciFourTermAvoidance.two_coloring
  refine ⟨c, ?_⟩
  intro x m hx hm _hlast hmono
  apply hglobal (c x)
  refine ⟨x, Nat.fib m, hx, ⟨m, hm, rfl⟩, ?_⟩
  intro i hi
  exact hmono i hi
