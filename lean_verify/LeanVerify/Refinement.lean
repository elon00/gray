import LeanVerify.Correctness
namespace LeanVerify
def grayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grayMint grayInit 2 (2 * grayUnitCostWei)).isSome = true := by decide
example : grayMint { grayInit with locked := 2 } 1 grayUnitCostWei = none := by decide
example : grayAcceptOwner grayInit 0 = none := by decide
end LeanVerify
