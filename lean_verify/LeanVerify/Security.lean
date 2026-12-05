import LeanVerify.Invariants
namespace LeanVerify
theorem inflatx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inflatx_lensMint st amt val = none := by
  simp [inflatx_lensMint, hLock]

theorem inflatx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inflatx_lensUnitCostWei) : inflatx_lensMint st amt val = none := by
  unfold inflatx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem inflatx_lens_zero_owner_rejected (st : ContractState) :
    inflatx_lensAcceptOwner st 0 = none := by
  simp [inflatx_lensAcceptOwner]
end LeanVerify
