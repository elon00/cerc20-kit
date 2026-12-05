import LeanVerify.Correctness
namespace LeanVerify
def cerc20_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerc20_kitMint cerc20_kitInit 2 (2 * cerc20_kitUnitCostWei)).isSome = true := by decide
example : cerc20_kitMint { cerc20_kitInit with locked := 2 } 1 cerc20_kitUnitCostWei = none := by decide
example : cerc20_kitAcceptOwner cerc20_kitInit 0 = none := by decide
end LeanVerify
