import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_zk_kyc_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_zk_kyc_aiMint st amt val = none := by
  simp [hashkey_zk_kyc_aiMint, hLock]

theorem hashkey_zk_kyc_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_zk_kyc_aiUnitCostWei) : hashkey_zk_kyc_aiMint st amt val = none := by
  unfold hashkey_zk_kyc_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_zk_kyc_ai_zero_owner_rejected (st : ContractState) :
    hashkey_zk_kyc_aiAcceptOwner st 0 = none := by
  simp [hashkey_zk_kyc_aiAcceptOwner]
end LeanVerify
