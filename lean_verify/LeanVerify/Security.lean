import LeanVerify.Invariants
namespace LeanVerify
theorem harbor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : harborMint st amt val = none := by
  simp [harborMint, hLock]

theorem harbor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * harborUnitCostWei) : harborMint st amt val = none := by
  unfold harborMint
  simp [Nat.not_le_of_lt hUnder]

theorem harbor_zero_owner_rejected (st : ContractState) :
    harborAcceptOwner st 0 = none := by
  simp [harborAcceptOwner]
end LeanVerify
