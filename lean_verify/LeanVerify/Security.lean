import LeanVerify.Invariants
namespace LeanVerify
theorem titanx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : titanxMint st amt val = none := by
  simp [titanxMint, hLock]

theorem titanx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * titanxUnitCostWei) : titanxMint st amt val = none := by
  unfold titanxMint
  simp [Nat.not_le_of_lt hUnder]

theorem titanx_zero_owner_rejected (st : ContractState) :
    titanxAcceptOwner st 0 = none := by
  simp [titanxAcceptOwner]
end LeanVerify
