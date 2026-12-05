import LeanVerify.Transitions
namespace LeanVerify
def algo_qainWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= algo_qainQuotaCap
end LeanVerify
