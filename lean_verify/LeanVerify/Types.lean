-- Grounded in convictx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def convictxUnitCostWei : Nat := 100000
def convictxMaxCap : Nat := 10000
def convictxDecimals : Nat := 18
inductive ConvictxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
