import LeanVerify.Invariants
namespace LeanVerify
theorem pipedeploy_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pipedeploy_runMint st amt val = none := by
  simp [pipedeploy_runMint, hLock]

theorem pipedeploy_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pipedeploy_runUnitCostWei) : pipedeploy_runMint st amt val = none := by
  unfold pipedeploy_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem pipedeploy_run_zero_owner_rejected (st : ContractState) :
    pipedeploy_runAcceptOwner st 0 = none := by
  simp [pipedeploy_runAcceptOwner]
end LeanVerify
