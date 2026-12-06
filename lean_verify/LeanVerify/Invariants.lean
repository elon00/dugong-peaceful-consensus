import LeanVerify.Transitions
namespace LeanVerify
def dugong_peaceful_consensusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dugong_peaceful_consensusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
