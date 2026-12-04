import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_synthetics_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_synthetics_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
