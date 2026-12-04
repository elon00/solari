import LeanVerify.Correctness
namespace LeanVerify
def solariInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solariMint solariInit 2 (2 * solariUnitCostWei)).isSome = true := by decide
example : solariMint { solariInit with locked := 2 } 1 solariUnitCostWei = none := by decide
example : solariAcceptOwner solariInit 0 = none := by decide
end LeanVerify
