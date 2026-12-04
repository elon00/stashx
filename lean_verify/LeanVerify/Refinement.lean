import LeanVerify.Correctness
namespace LeanVerify
def stashxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stashxMint stashxInit 2 (2 * stashxUnitCostWei)).isSome = true := by decide
example : stashxMint { stashxInit with locked := 2 } 1 stashxUnitCostWei = none := by decide
example : stashxAcceptOwner stashxInit 0 = none := by decide
end LeanVerify
