import LeanVerify.Transitions
namespace LeanVerify
def bazaarx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
