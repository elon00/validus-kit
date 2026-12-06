import LeanVerify.Correctness
namespace LeanVerify
def validus_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validus_kitMint validus_kitInit 2 (2 * validus_kitUnitCostWei)).isSome = true := by decide
example : validus_kitMint { validus_kitInit with locked := 2 } 1 validus_kitUnitCostWei = none := by decide
example : validus_kitAcceptOwner validus_kitInit 0 = none := by decide
end LeanVerify
