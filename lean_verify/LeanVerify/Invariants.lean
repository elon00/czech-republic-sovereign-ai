import LeanVerify.Transitions
namespace LeanVerify
def czech_republic_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= czech_republic_sovereign_aiQuotaCap
end LeanVerify
