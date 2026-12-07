import LeanVerify.Security
namespace LeanVerify
theorem solving_dwave_ipynb_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : solving_dwave_ipynbExecute st n c sig = some st') :
    solving_dwave_ipynbWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold solving_dwave_ipynbExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
