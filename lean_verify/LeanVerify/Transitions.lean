import LeanVerify.State
namespace LeanVerify
def chandrasekhar_limit_guardMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * chandrasekhar_limit_guardUnitCostWei then none
  else if st.totalSupply + amount > chandrasekhar_limit_guardMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def chandrasekhar_limit_guardAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
