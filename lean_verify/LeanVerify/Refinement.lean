import LeanVerify.Correctness
namespace LeanVerify
def dirac_delta_pulse_settleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dirac_delta_pulse_settleMint dirac_delta_pulse_settleInit 2 (2 * dirac_delta_pulse_settleUnitCostWei)).isSome = true := by decide
example : dirac_delta_pulse_settleMint { dirac_delta_pulse_settleInit with locked := 2 } 1 dirac_delta_pulse_settleUnitCostWei = none := by decide
example : dirac_delta_pulse_settleAcceptOwner dirac_delta_pulse_settleInit 0 = none := by decide
end LeanVerify
