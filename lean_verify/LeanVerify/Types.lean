-- Grounded in sealx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sealxUnitCostWei : Nat := 1
def sealxMaxCap : Nat := 10000
def sealxDecimals : Nat := 9
inductive SealxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
