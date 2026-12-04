-- Grounded in resonx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def resonxUnitCostWei : Nat := 1
def resonxMaxCap : Nat := 10000
def resonxDecimals : Nat := 9
inductive ResonxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
