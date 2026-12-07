-- Grounded in dirac-delta-pulse-settle (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dirac_delta_pulse_settleUnitCostWei : Nat := 100000
def dirac_delta_pulse_settleMaxCap : Nat := 10000
def dirac_delta_pulse_settleDecimals : Nat := 18
inductive DiracDeltaPulseSettleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
