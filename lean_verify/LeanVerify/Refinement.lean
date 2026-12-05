import LeanVerify.Correctness
namespace LeanVerify
def inflatx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inflatx_lensMint inflatx_lensInit 2 (2 * inflatx_lensUnitCostWei)).isSome = true := by decide
example : inflatx_lensMint { inflatx_lensInit with locked := 2 } 1 inflatx_lensUnitCostWei = none := by decide
example : inflatx_lensAcceptOwner inflatx_lensInit 0 = none := by decide
end LeanVerify
