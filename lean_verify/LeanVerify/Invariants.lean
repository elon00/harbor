import LeanVerify.Transitions
namespace LeanVerify
def harborSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= harborMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
