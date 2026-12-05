import LeanVerify.Correctness
namespace LeanVerify
def flamegas_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flamegas_runMint flamegas_runInit 2 (2 * flamegas_runUnitCostWei)).isSome = true := by decide
example : flamegas_runMint { flamegas_runInit with locked := 2 } 1 flamegas_runUnitCostWei = none := by decide
example : flamegas_runAcceptOwner flamegas_runInit 0 = none := by decide
end LeanVerify
