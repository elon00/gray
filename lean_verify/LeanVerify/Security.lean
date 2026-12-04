import LeanVerify.Invariants
namespace LeanVerify
theorem gray_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grayMint st amt val = none := by
  simp [grayMint, hLock]

theorem gray_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grayUnitCostWei) : grayMint st amt val = none := by
  unfold grayMint
  simp [Nat.not_le_of_lt hUnder]

theorem gray_zero_owner_rejected (st : ContractState) :
    grayAcceptOwner st 0 = none := by
  simp [grayAcceptOwner]
end LeanVerify
