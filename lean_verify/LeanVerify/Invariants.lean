import LeanVerify.Transitions
namespace LeanVerify
def convictxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= convictxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
