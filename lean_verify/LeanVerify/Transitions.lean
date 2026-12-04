import LeanVerify.State
namespace LeanVerify
def icrc1Transfer (isAnon : Bool) (st : IcrcLedgerState) (amount : Nat) :
    Option IcrcLedgerState :=
  if isAnon then none
  else if st.senderBalance < amount + icrc1Fee then none
  else some {
    senderBalance := st.senderBalance - amount - icrc1Fee,
    recipientBalance := st.recipientBalance + amount,
    totalSupply := st.totalSupply - icrc1Fee
  }

def stakeNeuron (isAnon : Bool) (amount delaySecs : Nat) : Option NeuronRecord :=
  if isAnon then none
  else if amount < minNeuronStake then none
  else if delaySecs < minDissolveDelaySecs then none
  else
    let bonus := if delaySecs >= longDelayThresholdSecs then 2 else 1
    some { stakedAmount := amount, dissolveDelaySecs := delaySecs, votingPower := amount * bonus }

def validateFips204Manifest (req : PqcManifestReq) : Bool :=
  if req.sha256HexLen != 64 then false
  else match req.alg with
  | PqcAlgorithm.ML_DSA_44 => req.pkHexLen == 2624 && req.sigHexLen == 4840
  | PqcAlgorithm.ML_DSA_65 => req.pkHexLen == 3904 && req.sigHexLen == 6618
  | PqcAlgorithm.ML_DSA_87 => req.pkHexLen == 5184 && req.sigHexLen == 9254
  | _ => true
end LeanVerify
