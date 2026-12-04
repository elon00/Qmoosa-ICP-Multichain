import LeanVerify.Correctness
namespace LeanVerify
def validMlDsa65 : PqcManifestReq :=
  { sha256HexLen := 64, alg := PqcAlgorithm.ML_DSA_65, pkHexLen := 3904, sigHexLen := 6618 }
example : validateFips204Manifest validMlDsa65 = true := by decide
example : icrc1Fee = 10000 /\ minNeuronStake = 100000000 := by decide
end LeanVerify
