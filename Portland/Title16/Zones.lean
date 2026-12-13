/-!
# Portland, Oregon — PCC §§16.20.210, 16.20.213, 16.90.235 and 16.90.345

Scope: a vehicle halts on a city street or highway. We consider voluntary
halts and obedience to police or a traffic sign/signal. Other causes, including
conflict avoidance, are outside this zone comparison. See README for sources.
-/

namespace Portland.Title16

/-- A passenger transfer means a temporary halt to load or unload passengers.
The duration is exact in milliseconds. Waiting for a passenger is separate. -/
inductive Halt where
  | passengerTransfer (ms : Nat)
  | otherVoluntary
  | obeyPoliceOrTrafficControl
  deriving Repr, DecidableEq

/-- §16.90.345. Even a momentary voluntary halt counts. -/
def Halt.isStop : Halt → Bool
  | .obeyPoliceOrTrafficControl => false
  | _ => true

/-- §16.90.235. Only the passenger exception has a duration test here. -/
def Halt.isParking : Halt → Bool
  | .passengerTransfer ms => decide (30_000 ≤ ms)
  | .otherVoluntary => true
  | .obeyPoliceOrTrafficControl => false

/-- §16.20.210, second sentence. -/
def Halt.fitsPassengerAllowance : Halt → Bool
  | .passengerTransfer ms => decide (ms ≤ 30_000)
  | _ => false

/-- §16.90.001 makes context relevant to applying Title 16 definitions. -/
inductive Reading where
  /-- Apply the parking ban and the restriction on stops independently. -/
  | independentBan
  /-- Treat the specific passenger allowance as an exception to the ban. -/
  | specificAllowance
  deriving Repr, DecidableEq

/-- Does §16.20.210 itself flag this halt in an applicable no-parking zone? -/
def noParkingZone (reading : Reading) (h : Halt) : Bool :=
  match reading with
  | .independentBan => h.isParking || (h.isStop && !h.fitsPassengerAllowance)
  | .specificAllowance => (h.isParking || h.isStop) && !h.fitsPassengerAllowance

/-- §16.20.213 has no passenger exception. -/
def noStoppingZone (h : Halt) : Bool := h.isParking || h.isStop

/-- The entire disagreement set, over all modeled halts and durations. -/
theorem readings_differ_iff (h : Halt) :
    noParkingZone .independentBan h ≠ noParkingZone .specificAllowance h ↔
      h = .passengerTransfer 30_000 := by
  cases h with
  | passengerTransfer ms =>
    by_cases early : ms < 30_000
    · simp [noParkingZone, Halt.isParking, Halt.isStop, Halt.fitsPassengerAllowance,
        Nat.not_le.mpr early, Nat.le_of_lt early, Nat.ne_of_lt early]
    · by_cases late : 30_000 < ms
      · simp [noParkingZone, Halt.isParking, Halt.isStop, Halt.fitsPassengerAllowance,
          Nat.not_le.mpr late, Nat.le_of_lt late, Nat.ne_of_gt late]
      · have eq : ms = 30_000 := by omega
        subst ms
        decide
  | otherVoluntary | obeyPoliceOrTrafficControl => decide

theorem passenger_always_flagged_in_no_stopping_zone (ms : Nat) :
    noStoppingZone (.passengerTransfer ms) = true := by
  simp [noStoppingZone, Halt.isStop]

end Portland.Title16
