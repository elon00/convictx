import LeanVerify.Invariants
namespace LeanVerify
theorem convictx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : convictxMint st amt val = none := by
  simp [convictxMint, hLock]

theorem convictx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * convictxUnitCostWei) : convictxMint st amt val = none := by
  unfold convictxMint
  simp [Nat.not_le_of_lt hUnder]

theorem convictx_zero_owner_rejected (st : ContractState) :
    convictxAcceptOwner st 0 = none := by
  simp [convictxAcceptOwner]
end LeanVerify
