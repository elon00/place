-- Grounded in place (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def placeUnitCostWei : Nat := 1
def placeMaxCap : Nat := 10000
def placeDecimals : Nat := 9
inductive PlaceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
