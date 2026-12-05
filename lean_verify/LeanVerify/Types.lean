-- Grounded in hashkey-zk-kyc-ai (contracts/HKZKYCProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_zk_kyc_aiUnitCostWei : Nat := 100000
def hashkey_zk_kyc_aiMaxCap : Nat := 10000
def hashkey_zk_kyc_aiDecimals : Nat := 9
inductive HashkeyZkKycAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
