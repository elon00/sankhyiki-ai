-- Grounded in sankhyiki-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def sankhyiki_aiQuotaCap : Nat := 10000
def sankhyiki_aiEpochUnit : Nat := 100000
inductive SankhyikiAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
