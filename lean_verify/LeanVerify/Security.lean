import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_synthetics_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_synthetics_sdkMint st amt val = none := by
  simp [qmoosa_synthetics_sdkMint, hLock]

theorem qmoosa_synthetics_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_synthetics_sdkUnitCostWei) : qmoosa_synthetics_sdkMint st amt val = none := by
  unfold qmoosa_synthetics_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_synthetics_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_synthetics_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_synthetics_sdkAcceptOwner]
end LeanVerify
