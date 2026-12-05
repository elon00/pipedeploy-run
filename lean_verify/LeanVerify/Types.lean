-- Grounded in pipedeploy-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipedeploy_runUnitCostWei : Nat := 100000
def pipedeploy_runMaxCap : Nat := 10000
def pipedeploy_runDecimals : Nat := 18
inductive PipedeployRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
