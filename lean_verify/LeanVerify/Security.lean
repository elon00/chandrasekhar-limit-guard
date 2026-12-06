import LeanVerify.Invariants
namespace LeanVerify
theorem chandrasekhar_limit_guard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chandrasekhar_limit_guardMint st amt val = none := by
  simp [chandrasekhar_limit_guardMint, hLock]

theorem chandrasekhar_limit_guard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chandrasekhar_limit_guardUnitCostWei) : chandrasekhar_limit_guardMint st amt val = none := by
  unfold chandrasekhar_limit_guardMint
  simp [Nat.not_le_of_lt hUnder]

theorem chandrasekhar_limit_guard_zero_owner_rejected (st : ContractState) :
    chandrasekhar_limit_guardAcceptOwner st 0 = none := by
  simp [chandrasekhar_limit_guardAcceptOwner]
end LeanVerify
