import LeanVerify.Transitions
namespace LeanVerify
def flamegas_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flamegas_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
