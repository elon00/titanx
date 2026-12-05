import LeanVerify.Transitions
namespace LeanVerify
def titanxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= titanxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
