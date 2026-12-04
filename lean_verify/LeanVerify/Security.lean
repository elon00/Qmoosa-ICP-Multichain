import LeanVerify.Invariants
namespace LeanVerify
theorem anonymous_icrc1_transfer_rejected (st : IcrcLedgerState) (amt : Nat) :
    icrc1Transfer true st amt = none := by
  simp [icrc1Transfer]

theorem anonymous_stake_rejected (amt delay : Nat) :
    stakeNeuron true amt delay = none := by
  simp [stakeNeuron]

theorem invalid_mldsa65_lengths_rejected (req : PqcManifestReq)
    (hAlg : req.alg = PqcAlgorithm.ML_DSA_65) (hPk : req.pkHexLen ≠ 3904) :
    validateFips204Manifest req = false := by
  unfold validateFips204Manifest
  split
  · rfl
  · rw [hAlg]
    simp [hPk]
end LeanVerify
