-- Grounded in vern-paxson-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def vern_paxson_aiUnitCostWei : Nat := 1
def vern_paxson_aiMaxCap : Nat := 10000
def vern_paxson_aiDecimals : Nat := 9
inductive VernPaxsonAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
