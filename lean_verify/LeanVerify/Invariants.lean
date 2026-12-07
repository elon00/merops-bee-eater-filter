import LeanVerify.Transitions
namespace LeanVerify
def merops_bee_eater_filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= merops_bee_eater_filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
