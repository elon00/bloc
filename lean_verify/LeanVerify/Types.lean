-- Grounded in bloc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blocUnitCostWei : Nat := 1
def blocMaxCap : Nat := 10000
def blocDecimals : Nat := 9
inductive BlocErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
