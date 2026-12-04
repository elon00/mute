-- Grounded in mute (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def muteUnitCostWei : Nat := 1
def muteMaxCap : Nat := 10000
def muteDecimals : Nat := 9
inductive MuteErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
