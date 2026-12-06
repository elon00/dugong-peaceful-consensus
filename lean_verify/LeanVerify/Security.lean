import LeanVerify.Invariants
namespace LeanVerify
theorem dugong_peaceful_consensus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dugong_peaceful_consensusMint st amt val = none := by
  simp [dugong_peaceful_consensusMint, hLock]

theorem dugong_peaceful_consensus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dugong_peaceful_consensusUnitCostWei) : dugong_peaceful_consensusMint st amt val = none := by
  unfold dugong_peaceful_consensusMint
  simp [Nat.not_le_of_lt hUnder]

theorem dugong_peaceful_consensus_zero_owner_rejected (st : ContractState) :
    dugong_peaceful_consensusAcceptOwner st 0 = none := by
  simp [dugong_peaceful_consensusAcceptOwner]
end LeanVerify
