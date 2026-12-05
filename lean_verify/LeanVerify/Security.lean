import LeanVerify.Invariants
namespace LeanVerify
theorem larry_fink_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : larry_fink_aiMint st amt val = none := by
  simp [larry_fink_aiMint, hLock]

theorem larry_fink_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * larry_fink_aiUnitCostWei) : larry_fink_aiMint st amt val = none := by
  unfold larry_fink_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem larry_fink_ai_zero_owner_rejected (st : ContractState) :
    larry_fink_aiAcceptOwner st 0 = none := by
  simp [larry_fink_aiAcceptOwner]
end LeanVerify
