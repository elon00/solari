import LeanVerify.Transitions
namespace LeanVerify
def solariSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solariMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
