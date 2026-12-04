import LeanVerify.Transitions
namespace LeanVerify
def optimusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
