import LeanVerify.Transitions
namespace LeanVerify
def bazaarx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bazaarx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
