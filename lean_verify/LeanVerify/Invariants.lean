import LeanVerify.Transitions
namespace LeanVerify
def qec_martinSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qec_martinMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
