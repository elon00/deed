import LeanVerify.Invariants
namespace LeanVerify
theorem deed_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deedMint st amt val = none := by
  simp [deedMint, hLock]

theorem deed_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deedUnitCostWei) : deedMint st amt val = none := by
  unfold deedMint
  simp [Nat.not_le_of_lt hUnder]

theorem deed_zero_owner_rejected (st : ContractState) :
    deedAcceptOwner st 0 = none := by
  simp [deedAcceptOwner]
end LeanVerify
