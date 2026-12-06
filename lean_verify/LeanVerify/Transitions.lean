import LeanVerify.State
namespace LeanVerify
def penrose_tiling_consensusMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * penrose_tiling_consensusUnitCostWei then none
  else if st.totalSupply + amount > penrose_tiling_consensusMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def penrose_tiling_consensusAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
