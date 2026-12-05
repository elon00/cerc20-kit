-- Grounded in cerc20-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerc20_kitUnitCostWei : Nat := 100000
def cerc20_kitMaxCap : Nat := 10000
def cerc20_kitDecimals : Nat := 18
inductive Cerc20KitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
