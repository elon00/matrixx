import LeanVerify.Correctness
namespace LeanVerify
def matrixxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (matrixxMint matrixxInit 2 (2 * matrixxUnitCostWei)).isSome = true := by decide
example : matrixxMint { matrixxInit with locked := 2 } 1 matrixxUnitCostWei = none := by decide
example : matrixxAcceptOwner matrixxInit 0 = none := by decide
end LeanVerify
