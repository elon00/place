import LeanVerify.Transitions
namespace LeanVerify
def placeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= placeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
