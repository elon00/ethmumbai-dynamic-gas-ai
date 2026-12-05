import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_dynamic_gas_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_dynamic_gas_aiMint ethmumbai_dynamic_gas_aiInit 2 (2 * ethmumbai_dynamic_gas_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_dynamic_gas_aiMint { ethmumbai_dynamic_gas_aiInit with locked := 2 } 1 ethmumbai_dynamic_gas_aiUnitCostWei = none := by decide
example : ethmumbai_dynamic_gas_aiAcceptOwner ethmumbai_dynamic_gas_aiInit 0 = none := by decide
end LeanVerify
