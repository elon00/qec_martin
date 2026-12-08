import LeanVerify.Correctness
namespace LeanVerify
def qec_martinInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qec_martinMint qec_martinInit 2 (2 * qec_martinUnitCostWei)).isSome = true := by decide
example : qec_martinMint { qec_martinInit with locked := 2 } 1 qec_martinUnitCostWei = none := by decide
example : qec_martinAcceptOwner qec_martinInit 0 = none := by decide
end LeanVerify
