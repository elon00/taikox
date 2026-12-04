import LeanVerify.Correctness
namespace LeanVerify
def taikoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taikoxMint taikoxInit 2 (2 * taikoxUnitCostWei)).isSome = true := by decide
example : taikoxMint { taikoxInit with locked := 2 } 1 taikoxUnitCostWei = none := by decide
example : taikoxAcceptOwner taikoxInit 0 = none := by decide
end LeanVerify
