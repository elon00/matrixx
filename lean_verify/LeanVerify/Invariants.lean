import LeanVerify.Transitions
namespace LeanVerify
def matrixxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= matrixxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
