import LeanVerify.Correctness
namespace LeanVerify
def sealxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sealxMint sealxInit 2 (2 * sealxUnitCostWei)).isSome = true := by decide
example : sealxMint { sealxInit with locked := 2 } 1 sealxUnitCostWei = none := by decide
example : sealxAcceptOwner sealxInit 0 = none := by decide
end LeanVerify
