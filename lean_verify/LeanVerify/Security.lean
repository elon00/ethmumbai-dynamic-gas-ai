import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_dynamic_gas_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_dynamic_gas_aiMint st amt val = none := by
  simp [ethmumbai_dynamic_gas_aiMint, hLock]

theorem ethmumbai_dynamic_gas_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_dynamic_gas_aiUnitCostWei) : ethmumbai_dynamic_gas_aiMint st amt val = none := by
  unfold ethmumbai_dynamic_gas_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_dynamic_gas_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_dynamic_gas_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_dynamic_gas_aiAcceptOwner]
end LeanVerify
