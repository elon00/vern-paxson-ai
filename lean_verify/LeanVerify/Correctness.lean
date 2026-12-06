import LeanVerify.Security
namespace LeanVerify
theorem vern_paxson_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vern_paxson_aiMint st amt val = some st') :
    st'.totalSupply <= vern_paxson_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vern_paxson_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vern_paxson_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vern_paxson_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vern_paxson_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
