import LeanVerify.Correctness
namespace LeanVerify
def vern_paxson_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vern_paxson_aiMint vern_paxson_aiInit 2 (2 * vern_paxson_aiUnitCostWei)).isSome = true := by decide
example : vern_paxson_aiMint { vern_paxson_aiInit with locked := 2 } 1 vern_paxson_aiUnitCostWei = none := by decide
example : vern_paxson_aiAcceptOwner vern_paxson_aiInit 0 = none := by decide
end LeanVerify
