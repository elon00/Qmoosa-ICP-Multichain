namespace LeanVerify
inductive PqcAlgorithm where
  | ML_DSA_44 | ML_DSA_65 | ML_DSA_87 | ML_KEM_768 | ML_KEM_1024
  deriving Repr, DecidableEq

def icrc1Fee : Nat := 10000
def minNeuronStake : Nat := 100000000
def minDissolveDelaySecs : Nat := 86400
def longDelayThresholdSecs : Nat := 15552000
end LeanVerify
