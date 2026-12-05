-- Grounded in inflatx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inflatx_lensUnitCostWei : Nat := 100000
def inflatx_lensMaxCap : Nat := 10000
def inflatx_lensDecimals : Nat := 18
inductive InflatxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
