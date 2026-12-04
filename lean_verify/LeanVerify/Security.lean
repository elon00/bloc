import LeanVerify.Invariants
namespace LeanVerify
theorem bloc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blocMint st amt val = none := by
  simp [blocMint, hLock]

theorem bloc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blocUnitCostWei) : blocMint st amt val = none := by
  unfold blocMint
  simp [Nat.not_le_of_lt hUnder]

theorem bloc_zero_owner_rejected (st : ContractState) :
    blocAcceptOwner st 0 = none := by
  simp [blocAcceptOwner]
end LeanVerify
