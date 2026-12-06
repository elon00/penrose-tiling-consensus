import LeanVerify.Invariants
namespace LeanVerify
theorem penrose_tiling_consensus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : penrose_tiling_consensusMint st amt val = none := by
  simp [penrose_tiling_consensusMint, hLock]

theorem penrose_tiling_consensus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * penrose_tiling_consensusUnitCostWei) : penrose_tiling_consensusMint st amt val = none := by
  unfold penrose_tiling_consensusMint
  simp [Nat.not_le_of_lt hUnder]

theorem penrose_tiling_consensus_zero_owner_rejected (st : ContractState) :
    penrose_tiling_consensusAcceptOwner st 0 = none := by
  simp [penrose_tiling_consensusAcceptOwner]
end LeanVerify
