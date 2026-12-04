-- Grounded in titanx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def titanxUnitCostWei : Nat := 1
def titanxMaxCap : Nat := 10000
def titanxDecimals : Nat := 9
inductive TitanxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
