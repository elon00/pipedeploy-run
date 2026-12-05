import LeanVerify.Transitions
namespace LeanVerify
def pipedeploy_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pipedeploy_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
