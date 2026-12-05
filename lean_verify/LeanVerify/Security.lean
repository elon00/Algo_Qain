import LeanVerify.Invariants
namespace LeanVerify
theorem algo_qain_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : algo_qainExecute st n c sig = none := by
  simp [algo_qainExecute, hP]

theorem algo_qain_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    algo_qainExecute st n c false = none := by
  simp [algo_qainExecute]

theorem algo_qain_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : algo_qainExecute st n c sig = none := by
  unfold algo_qainExecute
  rw [hSeen]
  simp
end LeanVerify
