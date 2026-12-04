import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_synthetics_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_synthetics_sdkMint qmoosa_synthetics_sdkInit 2 (2 * qmoosa_synthetics_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_synthetics_sdkMint { qmoosa_synthetics_sdkInit with locked := 2 } 1 qmoosa_synthetics_sdkUnitCostWei = none := by decide
example : qmoosa_synthetics_sdkAcceptOwner qmoosa_synthetics_sdkInit 0 = none := by decide
end LeanVerify
