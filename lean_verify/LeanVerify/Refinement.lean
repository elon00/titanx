import LeanVerify.Correctness
namespace LeanVerify
def titanxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (titanxMint titanxInit 2 (2 * titanxUnitCostWei)).isSome = true := by decide
example : titanxMint { titanxInit with locked := 2 } 1 titanxUnitCostWei = none := by decide
example : titanxAcceptOwner titanxInit 0 = none := by decide
end LeanVerify
