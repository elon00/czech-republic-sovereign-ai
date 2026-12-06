import LeanVerify.Invariants
namespace LeanVerify
theorem czech_republic_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : czech_republic_sovereign_aiExecute st n c sig = none := by
  simp [czech_republic_sovereign_aiExecute, hP]

theorem czech_republic_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    czech_republic_sovereign_aiExecute st n c false = none := by
  simp [czech_republic_sovereign_aiExecute]

theorem czech_republic_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : czech_republic_sovereign_aiExecute st n c sig = none := by
  unfold czech_republic_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
