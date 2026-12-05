-- Grounded in stashx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stashxUnitCostWei : Nat := 1
def stashxMaxCap : Nat := 10000
def stashxDecimals : Nat := 9
inductive StashxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
