import LeanVerify.Correctness
namespace LeanVerify
def muteInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (muteMint muteInit 2 (2 * muteUnitCostWei)).isSome = true := by decide
example : muteMint { muteInit with locked := 2 } 1 muteUnitCostWei = none := by decide
example : muteAcceptOwner muteInit 0 = none := by decide
end LeanVerify
