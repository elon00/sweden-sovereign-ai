import LeanVerify.Invariants
namespace LeanVerify
theorem sweden_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sweden_sovereign_aiExecute st n c sig = none := by
  simp [sweden_sovereign_aiExecute, hP]

theorem sweden_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sweden_sovereign_aiExecute st n c false = none := by
  simp [sweden_sovereign_aiExecute]

theorem sweden_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sweden_sovereign_aiExecute st n c sig = none := by
  unfold sweden_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
