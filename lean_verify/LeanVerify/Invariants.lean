import LeanVerify.Transitions
namespace LeanVerify
def icrc1FeeBurnConserved (before after : IcrcLedgerState) : Prop :=
  before.senderBalance + before.recipientBalance = after.senderBalance + after.recipientBalance + icrc1Fee

def neuronPowerBounded (n : NeuronRecord) : Prop :=
  n.votingPower >= n.stakedAmount /\ n.votingPower <= n.stakedAmount * 2
end LeanVerify
