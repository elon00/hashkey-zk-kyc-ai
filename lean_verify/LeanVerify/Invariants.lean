import LeanVerify.Transitions
namespace LeanVerify
def hashkey_zk_kyc_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_zk_kyc_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
