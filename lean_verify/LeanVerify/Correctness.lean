import LeanVerify.Security
namespace LeanVerify
theorem merops_bee_eater_filter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : merops_bee_eater_filterMint st amt val = some st') :
    st'.totalSupply <= merops_bee_eater_filterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold merops_bee_eater_filterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem merops_bee_eater_filter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : merops_bee_eater_filterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold merops_bee_eater_filterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
