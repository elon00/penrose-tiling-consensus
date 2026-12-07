import LeanVerify.Correctness
namespace LeanVerify
def penrose_tiling_consensusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (penrose_tiling_consensusMint penrose_tiling_consensusInit 2 (2 * penrose_tiling_consensusUnitCostWei)).isSome = true := by decide
example : penrose_tiling_consensusMint { penrose_tiling_consensusInit with locked := 2 } 1 penrose_tiling_consensusUnitCostWei = none := by decide
example : penrose_tiling_consensusAcceptOwner penrose_tiling_consensusInit 0 = none := by decide
end LeanVerify
