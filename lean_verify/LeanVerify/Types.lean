-- Grounded in bazaarx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarx_gateUnitCostWei : Nat := 100000
def bazaarx_gateMaxCap : Nat := 10000
def bazaarx_gateDecimals : Nat := 18
inductive BazaarxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
