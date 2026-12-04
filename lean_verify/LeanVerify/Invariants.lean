import LeanVerify.Transitions
namespace LeanVerify
def muteSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= muteMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
