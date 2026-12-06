-- Grounded in validus-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validus_kitUnitCostWei : Nat := 100000
def validus_kitMaxCap : Nat := 10000
def validus_kitDecimals : Nat := 18
inductive ValidusKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
