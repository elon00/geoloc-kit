import LeanVerify.Invariants
namespace LeanVerify
theorem geoloc_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : geoloc_kitMint st amt val = none := by
  simp [geoloc_kitMint, hLock]

theorem geoloc_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * geoloc_kitUnitCostWei) : geoloc_kitMint st amt val = none := by
  unfold geoloc_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem geoloc_kit_zero_owner_rejected (st : ContractState) :
    geoloc_kitAcceptOwner st 0 = none := by
  simp [geoloc_kitAcceptOwner]
end LeanVerify
