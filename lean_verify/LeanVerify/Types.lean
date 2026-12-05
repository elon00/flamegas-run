-- Grounded in flamegas-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flamegas_runUnitCostWei : Nat := 100000
def flamegas_runMaxCap : Nat := 10000
def flamegas_runDecimals : Nat := 18
inductive FlamegasRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
