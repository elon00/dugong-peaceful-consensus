-- Grounded in dugong-peaceful-consensus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dugong_peaceful_consensusUnitCostWei : Nat := 100000
def dugong_peaceful_consensusMaxCap : Nat := 10000
def dugong_peaceful_consensusDecimals : Nat := 18
inductive DugongPeacefulConsensusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
