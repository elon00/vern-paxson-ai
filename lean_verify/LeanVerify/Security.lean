import LeanVerify.Invariants
namespace LeanVerify
theorem vern_paxson_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vern_paxson_aiMint st amt val = none := by
  simp [vern_paxson_aiMint, hLock]

theorem vern_paxson_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vern_paxson_aiUnitCostWei) : vern_paxson_aiMint st amt val = none := by
  unfold vern_paxson_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem vern_paxson_ai_zero_owner_rejected (st : ContractState) :
    vern_paxson_aiAcceptOwner st 0 = none := by
  simp [vern_paxson_aiAcceptOwner]
end LeanVerify
