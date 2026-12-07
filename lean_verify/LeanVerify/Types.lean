-- Grounded in solving_dwave.ipynb. (solving_dwave.ipynb.)
namespace LeanVerify
def solving_dwave_ipynbQuotaCap : Nat := 10000
def solving_dwave_ipynbEpochUnit : Nat := 100000
inductive SolvingDwaveIpynbStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
