import LeanVerify.Types
namespace LeanVerify
structure IcrcLedgerState where
  senderBalance : Nat
  recipientBalance : Nat
  totalSupply : Nat
  deriving Repr, DecidableEq

structure NeuronRecord where
  stakedAmount : Nat
  dissolveDelaySecs : Nat
  votingPower : Nat
  deriving Repr, DecidableEq

structure PqcManifestReq where
  sha256HexLen : Nat
  alg : PqcAlgorithm
  pkHexLen : Nat
  sigHexLen : Nat
  deriving Repr, DecidableEq
end LeanVerify
