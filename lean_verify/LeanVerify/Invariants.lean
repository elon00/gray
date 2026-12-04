import LeanVerify.Transitions
namespace LeanVerify
def graySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
