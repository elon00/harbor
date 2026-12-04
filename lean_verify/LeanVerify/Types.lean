-- Grounded in harbor (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def harborUnitCostWei : Nat := 1
def harborMaxCap : Nat := 10000
def harborDecimals : Nat := 9
inductive HarborErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
