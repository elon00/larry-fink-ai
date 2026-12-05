-- Grounded in larry-fink-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def larry_fink_aiUnitCostWei : Nat := 1
def larry_fink_aiMaxCap : Nat := 10000
def larry_fink_aiDecimals : Nat := 9
inductive LarryFinkAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
