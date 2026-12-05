import LeanVerify.Transitions
namespace LeanVerify
def geoloc_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= geoloc_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
