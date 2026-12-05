import LeanVerify.Transitions
namespace LeanVerify
def autofx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= autofx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
