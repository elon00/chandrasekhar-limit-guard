-- Grounded in chandrasekhar-limit-guard (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chandrasekhar_limit_guardUnitCostWei : Nat := 100000
def chandrasekhar_limit_guardMaxCap : Nat := 10000
def chandrasekhar_limit_guardDecimals : Nat := 18
inductive ChandrasekharLimitGuardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
