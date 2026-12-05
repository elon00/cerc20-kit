import LeanVerify.Transitions
namespace LeanVerify
def cerc20_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerc20_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
