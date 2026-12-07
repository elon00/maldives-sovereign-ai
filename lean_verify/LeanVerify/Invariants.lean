import LeanVerify.Transitions
namespace LeanVerify
def maldives_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= maldives_sovereign_aiQuotaCap
end LeanVerify
