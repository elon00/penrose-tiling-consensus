import LeanVerify.Security
namespace LeanVerify
theorem penrose_tiling_consensus_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : penrose_tiling_consensusMint st amt val = some st') :
    st'.totalSupply <= penrose_tiling_consensusMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold penrose_tiling_consensusMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem penrose_tiling_consensus_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : penrose_tiling_consensusMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold penrose_tiling_consensusMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
