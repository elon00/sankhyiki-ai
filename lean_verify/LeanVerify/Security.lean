import LeanVerify.Invariants
namespace LeanVerify
theorem sankhyiki_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sankhyiki_aiExecute st n c sig = none := by
  simp [sankhyiki_aiExecute, hP]

theorem sankhyiki_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sankhyiki_aiExecute st n c false = none := by
  simp [sankhyiki_aiExecute]

theorem sankhyiki_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sankhyiki_aiExecute st n c sig = none := by
  unfold sankhyiki_aiExecute
  rw [hSeen]
  simp
end LeanVerify
