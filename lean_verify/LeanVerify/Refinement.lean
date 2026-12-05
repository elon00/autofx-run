import LeanVerify.Correctness
namespace LeanVerify
def autofx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (autofx_runMint autofx_runInit 2 (2 * autofx_runUnitCostWei)).isSome = true := by decide
example : autofx_runMint { autofx_runInit with locked := 2 } 1 autofx_runUnitCostWei = none := by decide
example : autofx_runAcceptOwner autofx_runInit 0 = none := by decide
end LeanVerify
