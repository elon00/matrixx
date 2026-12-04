-- Grounded in matrixx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def matrixxUnitCostWei : Nat := 1
def matrixxMaxCap : Nat := 10000
def matrixxDecimals : Nat := 9
inductive MatrixxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
