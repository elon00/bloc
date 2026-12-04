import LeanVerify.Correctness
namespace LeanVerify
def blocInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blocMint blocInit 2 (2 * blocUnitCostWei)).isSome = true := by decide
example : blocMint { blocInit with locked := 2 } 1 blocUnitCostWei = none := by decide
example : blocAcceptOwner blocInit 0 = none := by decide
end LeanVerify
