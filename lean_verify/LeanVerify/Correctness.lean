import LeanVerify.Security
namespace LeanVerify
theorem chandrasekhar_limit_guard_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chandrasekhar_limit_guardMint st amt val = some st') :
    st'.totalSupply <= chandrasekhar_limit_guardMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chandrasekhar_limit_guardMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chandrasekhar_limit_guard_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chandrasekhar_limit_guardMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chandrasekhar_limit_guardMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
