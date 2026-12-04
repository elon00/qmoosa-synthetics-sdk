-- Grounded in qmoosa-synthetics-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_synthetics_sdkUnitCostWei : Nat := 100000
def qmoosa_synthetics_sdkMaxCap : Nat := 10000
def qmoosa_synthetics_sdkDecimals : Nat := 18
inductive QmoosaSyntheticsSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
