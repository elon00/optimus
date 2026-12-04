-- Grounded in optimus (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optimusUnitCostWei : Nat := 100000
def optimusMaxCap : Nat := 10000
def optimusDecimals : Nat := 18
inductive OptimusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
