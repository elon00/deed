import LeanVerify.Transitions
namespace LeanVerify
def deedSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deedMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
