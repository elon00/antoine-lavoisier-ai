import LeanVerify.Correctness
namespace LeanVerify
def antoine_lavoisier_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (antoine_lavoisier_aiMint antoine_lavoisier_aiInit 2 (2 * antoine_lavoisier_aiUnitCostWei)).isSome = true := by decide
example : antoine_lavoisier_aiMint { antoine_lavoisier_aiInit with locked := 2 } 1 antoine_lavoisier_aiUnitCostWei = none := by decide
example : antoine_lavoisier_aiAcceptOwner antoine_lavoisier_aiInit 0 = none := by decide
end LeanVerify
