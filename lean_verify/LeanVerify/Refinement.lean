import LeanVerify.Correctness
namespace LeanVerify
def algo_qainInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (algo_qainExecute algo_qainInitNode 101 5 true).isSome = true := by decide
example : algo_qainExecute algo_qainInitNode 101 5 false = none := by decide
example : algo_qainExecute { algo_qainInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
