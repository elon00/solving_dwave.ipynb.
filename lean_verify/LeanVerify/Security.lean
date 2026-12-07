import LeanVerify.Invariants
namespace LeanVerify
theorem solving_dwave_ipynb_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : solving_dwave_ipynbExecute st n c sig = none := by
  simp [solving_dwave_ipynbExecute, hP]

theorem solving_dwave_ipynb_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    solving_dwave_ipynbExecute st n c false = none := by
  simp [solving_dwave_ipynbExecute]

theorem solving_dwave_ipynb_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : solving_dwave_ipynbExecute st n c sig = none := by
  unfold solving_dwave_ipynbExecute
  rw [hSeen]
  simp
end LeanVerify
