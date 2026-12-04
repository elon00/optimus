import LeanVerify.Invariants
namespace LeanVerify
theorem optimus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimusMint st amt val = none := by
  simp [optimusMint, hLock]

theorem optimus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimusUnitCostWei) : optimusMint st amt val = none := by
  unfold optimusMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimus_zero_owner_rejected (st : ContractState) :
    optimusAcceptOwner st 0 = none := by
  simp [optimusAcceptOwner]
end LeanVerify
