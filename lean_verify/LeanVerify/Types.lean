-- Grounded in geoloc-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def geoloc_kitUnitCostWei : Nat := 100000
def geoloc_kitMaxCap : Nat := 10000
def geoloc_kitDecimals : Nat := 18
inductive GeolocKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
