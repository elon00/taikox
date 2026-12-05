-- Grounded in taikox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taikoxUnitCostWei : Nat := 1
def taikoxMaxCap : Nat := 10000
def taikoxDecimals : Nat := 9
inductive TaikoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
