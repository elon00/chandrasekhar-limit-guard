import LeanVerify.Transitions
namespace LeanVerify
def chandrasekhar_limit_guardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chandrasekhar_limit_guardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
