import LeanVerify.Correctness
namespace LeanVerify
def pipedeploy_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pipedeploy_runMint pipedeploy_runInit 2 (2 * pipedeploy_runUnitCostWei)).isSome = true := by decide
example : pipedeploy_runMint { pipedeploy_runInit with locked := 2 } 1 pipedeploy_runUnitCostWei = none := by decide
example : pipedeploy_runAcceptOwner pipedeploy_runInit 0 = none := by decide
end LeanVerify
