import LeanVerify.Transitions
namespace LeanVerify
def sankhyiki_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sankhyiki_aiQuotaCap
end LeanVerify
