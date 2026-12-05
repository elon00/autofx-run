-- Grounded in autofx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def autofx_runUnitCostWei : Nat := 100000
def autofx_runMaxCap : Nat := 10000
def autofx_runDecimals : Nat := 18
inductive AutofxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
