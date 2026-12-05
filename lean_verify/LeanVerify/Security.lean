import LeanVerify.Invariants
namespace LeanVerify
theorem antoine_lavoisier_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : antoine_lavoisier_aiMint st amt val = none := by
  simp [antoine_lavoisier_aiMint, hLock]

theorem antoine_lavoisier_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * antoine_lavoisier_aiUnitCostWei) : antoine_lavoisier_aiMint st amt val = none := by
  unfold antoine_lavoisier_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem antoine_lavoisier_ai_zero_owner_rejected (st : ContractState) :
    antoine_lavoisier_aiAcceptOwner st 0 = none := by
  simp [antoine_lavoisier_aiAcceptOwner]
end LeanVerify
