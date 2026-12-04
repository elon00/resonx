import LeanVerify.Correctness
namespace LeanVerify
def resonxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (resonxMint resonxInit 2 (2 * resonxUnitCostWei)).isSome = true := by decide
example : resonxMint { resonxInit with locked := 2 } 1 resonxUnitCostWei = none := by decide
example : resonxAcceptOwner resonxInit 0 = none := by decide
end LeanVerify
