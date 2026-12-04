-- Grounded in solari (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solariUnitCostWei : Nat := 1
def solariMaxCap : Nat := 10000
def solariDecimals : Nat := 9
inductive SolariErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
