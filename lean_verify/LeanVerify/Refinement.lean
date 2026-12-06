import LeanVerify.Correctness
namespace LeanVerify
def chandrasekhar_limit_guardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chandrasekhar_limit_guardMint chandrasekhar_limit_guardInit 2 (2 * chandrasekhar_limit_guardUnitCostWei)).isSome = true := by decide
example : chandrasekhar_limit_guardMint { chandrasekhar_limit_guardInit with locked := 2 } 1 chandrasekhar_limit_guardUnitCostWei = none := by decide
example : chandrasekhar_limit_guardAcceptOwner chandrasekhar_limit_guardInit 0 = none := by decide
end LeanVerify
