import LeanVerify.Transitions
namespace LeanVerify
def resonxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= resonxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
