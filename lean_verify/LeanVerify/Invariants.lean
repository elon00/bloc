import LeanVerify.Transitions
namespace LeanVerify
def blocSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blocMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
