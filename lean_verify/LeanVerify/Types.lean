-- Grounded in merops-bee-eater-filter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def merops_bee_eater_filterUnitCostWei : Nat := 100000
def merops_bee_eater_filterMaxCap : Nat := 10000
def merops_bee_eater_filterDecimals : Nat := 18
inductive MeropsBeeEaterFilterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
