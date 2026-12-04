import LeanVerify.Invariants
namespace LeanVerify
theorem place_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : placeMint st amt val = none := by
  simp [placeMint, hLock]

theorem place_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * placeUnitCostWei) : placeMint st amt val = none := by
  unfold placeMint
  simp [Nat.not_le_of_lt hUnder]

theorem place_zero_owner_rejected (st : ContractState) :
    placeAcceptOwner st 0 = none := by
  simp [placeAcceptOwner]
end LeanVerify
