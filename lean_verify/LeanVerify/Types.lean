-- Grounded in bazaarx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarx_runUnitCostWei : Nat := 100000
def bazaarx_runMaxCap : Nat := 10000
def bazaarx_runDecimals : Nat := 18
inductive BazaarxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
