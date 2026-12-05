-- Grounded in ethmumbai-dynamic-gas-ai (contracts/EMGASProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_dynamic_gas_aiUnitCostWei : Nat := 100000
def ethmumbai_dynamic_gas_aiMaxCap : Nat := 10000
def ethmumbai_dynamic_gas_aiDecimals : Nat := 9
inductive EthmumbaiDynamicGasAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
