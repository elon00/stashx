import LeanVerify.Transitions
namespace LeanVerify
def stashxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stashxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
