-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Recurrence.A124056Occurrence

theorem wishpool_solution : wishpool_target_prop := by
  intro a initial recurrence k hk
  obtain ⟨sourceInitial, sourceRecurrence⟩ :=
    D5.S3.Arith.Recurrence.A124056Occurrence.source_specification
  have agrees : ∀ n : ℕ, 0 < n →
      a n = D5.S3.Arith.Recurrence.A124056Occurrence.sourceTerm n := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
        intro hn
        by_cases hOne : n = 1
        · subst n
          exact initial.trans sourceInitial.symm
        · obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
          have hm : 0 < m := by omega
          have hPrevious := ih m (Nat.lt_succ_self m) hm
          rw [recurrence m hm, sourceRecurrence m hm, hPrevious]
          apply congrArg Finset.card
          ext i
          by_cases hi : i ∈ Finset.Icc 1 m
          · obtain ⟨hiLower, hiUpper⟩ := Finset.mem_Icc.mp hi
            have hTerm := ih i (by omega) (by omega)
            simp only [Finset.mem_filter, hTerm]
          · simp only [Finset.mem_filter, hi, false_and]
  obtain ⟨n, hn, hValue⟩ :=
    D5.S3.Arith.Recurrence.A124056Occurrence.full_positive_occurrence k hk
  exact ⟨n, hn, (agrees n hn).trans hValue⟩
