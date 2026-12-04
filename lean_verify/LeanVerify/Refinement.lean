import LeanVerify.Correctness
namespace LeanVerify
def convictxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (convictxMint convictxInit 2 (2 * convictxUnitCostWei)).isSome = true := by decide
example : convictxMint { convictxInit with locked := 2 } 1 convictxUnitCostWei = none := by decide
example : convictxAcceptOwner convictxInit 0 = none := by decide
end LeanVerify
