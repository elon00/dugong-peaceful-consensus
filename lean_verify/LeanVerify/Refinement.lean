import LeanVerify.Correctness
namespace LeanVerify
def dugong_peaceful_consensusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dugong_peaceful_consensusMint dugong_peaceful_consensusInit 2 (2 * dugong_peaceful_consensusUnitCostWei)).isSome = true := by decide
example : dugong_peaceful_consensusMint { dugong_peaceful_consensusInit with locked := 2 } 1 dugong_peaceful_consensusUnitCostWei = none := by decide
example : dugong_peaceful_consensusAcceptOwner dugong_peaceful_consensusInit 0 = none := by decide
end LeanVerify
