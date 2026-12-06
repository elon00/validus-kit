import LeanVerify.Transitions
namespace LeanVerify
def validus_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validus_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
