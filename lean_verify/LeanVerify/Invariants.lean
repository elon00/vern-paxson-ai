import LeanVerify.Transitions
namespace LeanVerify
def vern_paxson_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vern_paxson_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
