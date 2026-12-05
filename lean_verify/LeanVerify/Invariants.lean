import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_dynamic_gas_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_dynamic_gas_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
