import LeanVerify.Correctness
namespace LeanVerify
def merops_bee_eater_filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (merops_bee_eater_filterMint merops_bee_eater_filterInit 2 (2 * merops_bee_eater_filterUnitCostWei)).isSome = true := by decide
example : merops_bee_eater_filterMint { merops_bee_eater_filterInit with locked := 2 } 1 merops_bee_eater_filterUnitCostWei = none := by decide
example : merops_bee_eater_filterAcceptOwner merops_bee_eater_filterInit 0 = none := by decide
end LeanVerify
