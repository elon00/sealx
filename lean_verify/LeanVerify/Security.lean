import LeanVerify.Invariants
namespace LeanVerify
theorem sealx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sealxMint st amt val = none := by
  simp [sealxMint, hLock]

theorem sealx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sealxUnitCostWei) : sealxMint st amt val = none := by
  unfold sealxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sealx_zero_owner_rejected (st : ContractState) :
    sealxAcceptOwner st 0 = none := by
  simp [sealxAcceptOwner]
end LeanVerify
