import LeanVerify.Invariants
namespace LeanVerify
theorem resonx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : resonxMint st amt val = none := by
  simp [resonxMint, hLock]

theorem resonx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * resonxUnitCostWei) : resonxMint st amt val = none := by
  unfold resonxMint
  simp [Nat.not_le_of_lt hUnder]

theorem resonx_zero_owner_rejected (st : ContractState) :
    resonxAcceptOwner st 0 = none := by
  simp [resonxAcceptOwner]
end LeanVerify
