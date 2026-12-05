import LeanVerify.Transitions
namespace LeanVerify
def antoine_lavoisier_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= antoine_lavoisier_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
