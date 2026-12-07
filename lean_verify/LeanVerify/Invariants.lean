import LeanVerify.Transitions
namespace LeanVerify
def sweden_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sweden_sovereign_aiQuotaCap
end LeanVerify
