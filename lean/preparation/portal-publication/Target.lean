import Mathlib

def bfvIncreasingRoot {n : ℕ} (permutation : Equiv.Perm (Fin n)) (k : ℕ) : Prop :=
  ∃ block : Fin n → Fin k,
    (∀ label : Fin k, (Finset.univ.filter fun i : Fin n => block i = label).card = n / k) ∧
    (∀ i j : Fin n, i < j → block i = block j → permutation i < permutation j)

def bfvUniversalIncreasingRoots {n : ℕ} (permutation : Equiv.Perm (Fin n)) : Prop :=
  ∀ k : ℕ, k ∣ n → 1 < k → k < n → bfvIncreasingRoot permutation k

noncomputable def bfvLargestPrimeDivisor (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range (n + 1)).filter fun p => Nat.Prime p ∧ p ∣ n).sup id

/-- Encode the length and the zero-based values as unary blocks delimited by zero bits. -/
def bfvPermutationInput {n : ℕ} (permutation : Equiv.Perm (Fin n)) : List Bool :=
  (List.replicate n true ++ [false]) ++
    (List.finRange n).flatMap (fun i => List.replicate (permutation i).val true ++ [false])

/-- The tape alphabet has a blank, two input bits, and finitely many work symbols. -/
abbrev BfvTapeSymbol (workSymbols : ℕ) := Option Bool ⊕ Fin workSymbols

inductive BfvDirection
  | left
  | right

/-- A deterministic single-tape Turing machine with Boolean halting outputs. -/
structure BfvMachine where
  states : ℕ
  workSymbols : ℕ
  initialState : Fin states
  transition : Fin states → BfvTapeSymbol workSymbols →
    Bool ⊕ (Fin states × BfvTapeSymbol workSymbols × BfvDirection)

structure BfvConfiguration (machine : BfvMachine) where
  state : Fin machine.states
  head : ℤ
  tape : ℤ → BfvTapeSymbol machine.workSymbols

/-- Simulate at most the given number of transitions, preserving a halting output. -/
def bfvRun (machine : BfvMachine) (input : List Bool) :
    ℕ → Bool ⊕ BfvConfiguration machine
  | 0 =>
    .inr
      { state := machine.initialState
        head := 0
        tape := fun i => if i < 0 then .inl none else .inl (input[i.toNat]?) }
  | steps + 1 =>
    match bfvRun machine input steps with
    | .inl answer => .inl answer
    | .inr current =>
      match machine.transition current.state (current.tape current.head) with
      | .inl answer => .inl answer
      | .inr (state, symbol, direction) =>
        let head :=
          match direction with
          | .left => current.head - 1
          | .right => current.head + 1
        .inr
          { state := state
            head := head
            tape := fun i => if i = current.head then symbol else current.tape i }

/-- Bouvel, Fertin, and Vialette's FPT question for universal increasing-root recognition. -/
def wishpool_target_prop : Prop :=
  ∃ (machine : BfvMachine) (factor : ℕ → ℕ) (exponent : ℕ),
    Computable factor ∧
      ∀ (n : ℕ), 2 ≤ n → ∀ permutation : Equiv.Perm (Fin n),
        ∃ answer : Bool,
          bfvRun machine (bfvPermutationInput permutation)
              (factor (bfvLargestPrimeDivisor n) * n ^ exponent) = .inl answer ∧
            (answer = true ↔ bfvUniversalIncreasingRoots permutation)
