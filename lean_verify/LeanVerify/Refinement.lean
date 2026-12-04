import LeanVerify.Correctness
namespace LeanVerify
def harborInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (harborMint harborInit 2 (2 * harborUnitCostWei)).isSome = true := by decide
example : harborMint { harborInit with locked := 2 } 1 harborUnitCostWei = none := by decide
example : harborAcceptOwner harborInit 0 = none := by decide
end LeanVerify
