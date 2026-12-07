import LeanVerify.Transitions
namespace LeanVerify
def penrose_tiling_consensusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= penrose_tiling_consensusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
