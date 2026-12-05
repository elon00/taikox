import LeanVerify.Transitions
namespace LeanVerify
def taikoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taikoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
