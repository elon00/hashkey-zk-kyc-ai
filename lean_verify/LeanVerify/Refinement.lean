import LeanVerify.Correctness
namespace LeanVerify
def hashkey_zk_kyc_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_zk_kyc_aiMint hashkey_zk_kyc_aiInit 2 (2 * hashkey_zk_kyc_aiUnitCostWei)).isSome = true := by decide
example : hashkey_zk_kyc_aiMint { hashkey_zk_kyc_aiInit with locked := 2 } 1 hashkey_zk_kyc_aiUnitCostWei = none := by decide
example : hashkey_zk_kyc_aiAcceptOwner hashkey_zk_kyc_aiInit 0 = none := by decide
end LeanVerify
