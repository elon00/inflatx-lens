import LeanVerify.Transitions
namespace LeanVerify
def inflatx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inflatx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
