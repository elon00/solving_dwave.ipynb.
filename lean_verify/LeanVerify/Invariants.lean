import LeanVerify.Transitions
namespace LeanVerify
def solving_dwave_ipynbWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= solving_dwave_ipynbQuotaCap
end LeanVerify
