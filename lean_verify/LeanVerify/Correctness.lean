import LeanVerify.Security
namespace LeanVerify
theorem icrc1_transfer_fee_accounting (isAnon : Bool) (st st' : IcrcLedgerState) (amt : Nat)
    (hTx : icrc1Transfer isAnon st amt = some st') :
    icrc1FeeBurnConserved st st' := by
  unfold icrc1Transfer at hTx
  split at hTx
  · contradiction
  · split at hTx
    · contradiction
    · injection hTx with hEq
      subst hEq
      unfold icrc1FeeBurnConserved
      dsimp only
      omega

theorem stake_neuron_power_bounded (isAnon : Bool) (amt delay : Nat) (n : NeuronRecord)
    (hStake : stakeNeuron isAnon amt delay = some n) :
    neuronPowerBounded n := by
  unfold stakeNeuron at hStake
  split at hStake
  · contradiction
  · split at hStake
    · contradiction
    · split at hStake
      · contradiction
      · dsimp only at hStake
        split at hStake
        · injection hStake with hEq; subst hEq; unfold neuronPowerBounded; dsimp only; omega
        · injection hStake with hEq; subst hEq; unfold neuronPowerBounded; dsimp only; omega
end LeanVerify
