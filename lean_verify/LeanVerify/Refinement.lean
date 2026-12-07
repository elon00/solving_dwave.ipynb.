import LeanVerify.Correctness
namespace LeanVerify
def solving_dwave_ipynbInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (solving_dwave_ipynbExecute solving_dwave_ipynbInitNode 101 5 true).isSome = true := by decide
example : solving_dwave_ipynbExecute solving_dwave_ipynbInitNode 101 5 false = none := by decide
example : solving_dwave_ipynbExecute { solving_dwave_ipynbInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
