import LeanVerify.Correctness
namespace LeanVerify
def deedInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deedMint deedInit 2 (2 * deedUnitCostWei)).isSome = true := by decide
example : deedMint { deedInit with locked := 2 } 1 deedUnitCostWei = none := by decide
example : deedAcceptOwner deedInit 0 = none := by decide
end LeanVerify
