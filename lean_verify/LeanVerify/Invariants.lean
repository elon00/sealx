import LeanVerify.Transitions
namespace LeanVerify
def sealxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sealxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
