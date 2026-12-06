import LeanVerify.Invariants
namespace LeanVerify
theorem maldives_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : maldives_sovereign_aiExecute st n c sig = none := by
  simp [maldives_sovereign_aiExecute, hP]

theorem maldives_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    maldives_sovereign_aiExecute st n c false = none := by
  simp [maldives_sovereign_aiExecute]

theorem maldives_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : maldives_sovereign_aiExecute st n c sig = none := by
  unfold maldives_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
