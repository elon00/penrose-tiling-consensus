-- Grounded in penrose-tiling-consensus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def penrose_tiling_consensusUnitCostWei : Nat := 100000
def penrose_tiling_consensusMaxCap : Nat := 10000
def penrose_tiling_consensusDecimals : Nat := 18
inductive PenroseTilingConsensusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
