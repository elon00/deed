-- Grounded in deed (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deedUnitCostWei : Nat := 1
def deedMaxCap : Nat := 10000
def deedDecimals : Nat := 9
inductive DeedErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
