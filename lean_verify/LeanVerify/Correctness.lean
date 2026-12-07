import LeanVerify.Security
namespace LeanVerify
theorem dirac_delta_pulse_settle_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dirac_delta_pulse_settleMint st amt val = some st') :
    st'.totalSupply <= dirac_delta_pulse_settleMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dirac_delta_pulse_settleMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dirac_delta_pulse_settle_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dirac_delta_pulse_settleMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dirac_delta_pulse_settleMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
