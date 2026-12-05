-- Grounded in antoine-lavoisier-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def antoine_lavoisier_aiUnitCostWei : Nat := 1
def antoine_lavoisier_aiMaxCap : Nat := 10000
def antoine_lavoisier_aiDecimals : Nat := 9
inductive AntoineLavoisierAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
