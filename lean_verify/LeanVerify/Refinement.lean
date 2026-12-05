import LeanVerify.Correctness
namespace LeanVerify
def bazaarx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bazaarx_runMint bazaarx_runInit 2 (2 * bazaarx_runUnitCostWei)).isSome = true := by decide
example : bazaarx_runMint { bazaarx_runInit with locked := 2 } 1 bazaarx_runUnitCostWei = none := by decide
example : bazaarx_runAcceptOwner bazaarx_runInit 0 = none := by decide
end LeanVerify
