import LeanVerify.Invariants
namespace LeanVerify
theorem dirac_delta_pulse_settle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dirac_delta_pulse_settleMint st amt val = none := by
  simp [dirac_delta_pulse_settleMint, hLock]

theorem dirac_delta_pulse_settle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dirac_delta_pulse_settleUnitCostWei) : dirac_delta_pulse_settleMint st amt val = none := by
  unfold dirac_delta_pulse_settleMint
  simp [Nat.not_le_of_lt hUnder]

theorem dirac_delta_pulse_settle_zero_owner_rejected (st : ContractState) :
    dirac_delta_pulse_settleAcceptOwner st 0 = none := by
  simp [dirac_delta_pulse_settleAcceptOwner]
end LeanVerify
