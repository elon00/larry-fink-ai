import LeanVerify.Transitions
namespace LeanVerify
def larry_fink_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= larry_fink_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
