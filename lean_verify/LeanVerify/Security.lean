import LeanVerify.Invariants
namespace LeanVerify
theorem merops_bee_eater_filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : merops_bee_eater_filterMint st amt val = none := by
  simp [merops_bee_eater_filterMint, hLock]

theorem merops_bee_eater_filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * merops_bee_eater_filterUnitCostWei) : merops_bee_eater_filterMint st amt val = none := by
  unfold merops_bee_eater_filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem merops_bee_eater_filter_zero_owner_rejected (st : ContractState) :
    merops_bee_eater_filterAcceptOwner st 0 = none := by
  simp [merops_bee_eater_filterAcceptOwner]
end LeanVerify
