import LeanVerify.Invariants
namespace LeanVerify
theorem mute_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : muteMint st amt val = none := by
  simp [muteMint, hLock]

theorem mute_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * muteUnitCostWei) : muteMint st amt val = none := by
  unfold muteMint
  simp [Nat.not_le_of_lt hUnder]

theorem mute_zero_owner_rejected (st : ContractState) :
    muteAcceptOwner st 0 = none := by
  simp [muteAcceptOwner]
end LeanVerify
