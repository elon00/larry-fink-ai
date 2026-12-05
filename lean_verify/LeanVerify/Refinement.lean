import LeanVerify.Correctness
namespace LeanVerify
def larry_fink_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (larry_fink_aiMint larry_fink_aiInit 2 (2 * larry_fink_aiUnitCostWei)).isSome = true := by decide
example : larry_fink_aiMint { larry_fink_aiInit with locked := 2 } 1 larry_fink_aiUnitCostWei = none := by decide
example : larry_fink_aiAcceptOwner larry_fink_aiInit 0 = none := by decide
end LeanVerify
