import LeanVerify.Transitions
namespace LeanVerify
def dirac_delta_pulse_settleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dirac_delta_pulse_settleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
