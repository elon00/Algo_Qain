-- Grounded in Algo_Qain (backend_fastapi.py, check_deployments.py, demo_deployment.py, test_integration.py)
namespace LeanVerify
def algo_qainQuotaCap : Nat := 10000
def algo_qainEpochUnit : Nat := 100000
inductive AlgoQainStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
