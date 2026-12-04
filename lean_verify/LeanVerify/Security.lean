import LeanVerify.Invariants
namespace LeanVerify
theorem stashx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stashxMint st amt val = none := by
  simp [stashxMint, hLock]

theorem stashx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stashxUnitCostWei) : stashxMint st amt val = none := by
  unfold stashxMint
  simp [Nat.not_le_of_lt hUnder]

theorem stashx_zero_owner_rejected (st : ContractState) :
    stashxAcceptOwner st 0 = none := by
  simp [stashxAcceptOwner]
end LeanVerify
